import subprocess, os, sys

# Build path dynamically
parts = ['C:', 'Users', 'Anit', 'AppData', 'Local', 'MEGAcmd', 'mega-ls.bat']
tool = os.sep.join(parts)

folders = [
    "/The Vibe Marketer - 10 skills to turn Claude Code into a marketing team that sells",
    "/MASTER AI CREATIVE STRATEGY - 60-Day Blueprint",
    "/Digital Marketer - Deploy a World-Class AI Copywriter in 90 Minutes",
    "/Digital Marketer - Leads AI Accelerator and Elite Coaching Program",
    "/Marketing in 10 Dimensions by Perry Marshall",
    "/The AI Ad Alchemists",
    "/STORYBOARD AI Academy (Agency-Level AI Ads)",
    "/Seth Godin - Ad Creative Academy",
    "/The Big Book of Static Ad Frameworks + AI Ad Copycat System",
    "/7 Figure AI Funnels + Funnel Conversion Checklist",
    "/AD Creative System - Smart Marketer - Molly Pittman",
    "/God Tier Ads Framework + Workshop Library by Ed Leake (Update)",
    "/Email Marketing Heroes - Email Hero Blueprint",
    "/Email Marketing Heroes - The Automated Email Sales Engine",
    "/AI SEO Mastery Pro By Caleb Ulku",
    "/Claude Code Kit - 50+ Combined Skill Files",
    "/Stephen G. Pope - NO CODES ARCHITECT 2025 VERSION UPDATED - AI AGENTS AUTOMATION",
    "/AI For Sales (AI Outreach & Prospecting System)",
    "/Vibe Marketers by James Dickerson",
    "/Magic Library - Create high converting ads in minutes",
]

for i, folder in enumerate(folders, 1):
    print(f"\n=== FOLDER {i}: {folder} ===")
    try:
        result = subprocess.run([tool, folder], capture_output=True, text=True, timeout=30)
        print(result.stdout)
        if result.stderr:
            print(f"STDERR: {result.stderr}")
    except Exception as e:
        print(f"Error: {e}")

print("\n=== COMPLETE ===")
