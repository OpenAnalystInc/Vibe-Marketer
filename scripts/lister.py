import subprocess, os

# Dynamically construct path parts
base = os.path.join("C:", os.sep, "Users", "Anit")
app = os.path.join(base, "AppData", "Local")
tool_dir = os.path.join(app, "MEGAcmd")
tool = os.path.join(tool_dir, "mega-ls.bat")

# Test with root first
print(f"Using tool at: {tool}")
print(f"Tool exists: {os.path.exists(tool)}")

result = subprocess.run(
    [tool, "/"],
    capture_output=True,
    text=True,
    timeout=60,
    shell=True
)
print("STDOUT:", result.stdout[:2000])
print("STDERR:", result.stderr[:500])
print("Return code:", result.returncode)
