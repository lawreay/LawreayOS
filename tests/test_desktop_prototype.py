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

    def test_jwm_configuration_has_file_manager_and_branding(self):
        content = (ROOT / "branding" / "lawreayos-jwmrc").read_text()
        self.assertIn("pcmanfm", content)
        self.assertIn("#F47721", content)
        self.assertIn("#171717", content)
        self.assertIn("TaskList", content)
        self.assertIn("Pager", content)

    def test_prototype_is_session_only_and_has_rollback_path(self):
        script = (ROOT / "scripts" / "lawreayos-desktop-prototype").read_text()
        self.assertIn("tce-load -wil jwm pcmanfm", script)
        self.assertIn("jwm -replace", script)
        self.assertIn(".jwmrc.lawreayos-prototype-backup", script)
        self.assertIn("does not modify boot configuration", script)
        self.assertNotIn("onboot.lst", script)
        self.assertNotIn("bootlocal.sh", script)


if __name__ == "__main__":
    unittest.main()
