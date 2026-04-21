import os
import yaml
from jinja2 import Environment, FileSystemLoader

def generate_html(data, parent_id=""):
    html = ""
    for key, value in data.items():
        if isinstance(value, dict):
            html += f'<li>\n'
            html += f'  <input type="checkbox" id="{parent_id}{key}" checked="checked">\n'
            html += f'  <label for="{parent_id}{key}">{key}</label>\n'
            html += f'  <ul class="pure-tree">\n'
            html += generate_html(value, f"{parent_id}{key}-")
            html += f'  </ul>\n'
            html += f'</li>\n'
        elif isinstance(value, list):
            for item in value:
                html += f'<li class="pure-tree_link"><a href="{item["url"]}" title="{item["name"]}" target="_blank">{item["name"]}</a></li>\n'
    return html

def main():
    with open('config.yml', 'r') as file:
        data = yaml.safe_load(file)

    html_content = generate_html(data)

    env = Environment(loader=FileSystemLoader('.'))
    template = env.get_template('index.html.jinja2')
    html = template.render(html_content=html_content)

    with open('index.html', 'w') as file:
        file.write(html)

if __name__ == "__main__":
    main()