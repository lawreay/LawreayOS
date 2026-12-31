import pathlib
import unittest
import xml.etree.ElementTree as ET


ROOT = pathlib.Path(__file__).resolve().parents[1]


class DesktopPrototypeTests(unittest.TestCase):
    def test_jwm_configuration_is_valid_xml(self):
        config = ROOT / "branding" / "lawreayos-jwmrc"
        root = ET.parse(config).getroot()
        self.assertEqual(root.tag, "JWM")
        self.assertIsNotNone(root.find("Tray"))
        self.assertIsNotNone(root.find("RootMenu"))
        self.assertIsNotNone(root.find("WindowStyle"))

    def test_jwm_configuration_uses_jwm_23_syntax_and_native_menus(self):
        root = ET.parse(ROOT / "branding" / "lawreayos-jwmrc").getroot()
        tray = root.find("Tray")
        self.assertEqual(tray.attrib["autohide"], "off")
        self.assertEqual(tray.attrib["width"], "-1")
        button = tray.find("TrayButton")
        self.assertEqual(button.text, "root:3")
        self.assertNotIn("action", button.attrib)
        window_style = root.find("WindowStyle")
        self.assertIsNotNone(window_style.find("Foreground"))
        self.assertIsNotNone(window_style.find("Background"))
        self.assertIsNone(window_style.find("Inactive"))
        root_menu = root.find("RootMenu")
        includes = [node.text for node in root_menu.findall("Include")]
        self.assertIn("/usr/local/tce.jwm", includes)
        self.assertIn("./.jwmrc-ondemand", includes)
        self.assertIn("/tmp/.jwm-sysmenu", includes)

    def test_jwm_configuration_has_file_manager_and_branding(self):
        content = (ROOT / "branding" / "lawreayos-jwmrc").read_text()
        self.assertIn("pcmanfm", content)
        self.assertIn("#F47721", content)
        self.assertIn("#171717", content)
        self.assertIn("TaskList", content)
        self.assertIn("Pager", content)

    def test_jwm_shortcuts_use_documented_modifier_attributes(self):
        root = ET.parse(ROOT / "branding" / "lawreayos-jwmrc").getroot()
        keys = {(node.attrib.get("mask", ""), node.attrib.get("key", "")): node.text for node in root.findall("Key")}
        self.assertEqual(keys.get(("A", "F4")), "close")
        self.assertEqual(keys.get(("A", "Tab")), "next")
        self.assertNotIn(("","A-F4"), keys)
        self.assertNotIn(("","A-Tab"), keys)

    def test_prototype_is_session_only_and_has_rollback_path(self):
        script = (ROOT / "scripts" / "lawreayos-desktop-prototype").read_text()
        self.assertIn("tce-load -wil jwm pcmanfm", script)
        self.assertIn("jwm_initmenu", script)
        self.assertIn("jwm -replace", script)
        self.assertIn(".jwmrc.lawreayos-prototype-backup", script)
        self.assertIn("does not modify boot configuration", script)
        self.assertNotIn("onboot.lst", script)
        self.assertNotIn("bootlocal.sh", script)


if __name__ == "__main__":
    unittest.main()
