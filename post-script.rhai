// keep the selected license
let license = variable::get("license");
file::rename("licenses/LICENSE-" + license, "LICENSE");
file::delete("licenses");

file::rename("README-TEMPLATE.md", "README.md");

// replace template-repo dependabot config with the full generated-project config
file::delete(".github/dependabot.yml");
file::rename(".github/dependabot-template.yml", ".github/dependabot.yml");
