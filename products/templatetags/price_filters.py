from django import template

register = template.Library()


@register.filter
def vnd(value):
    """Format numeric price with dot thousand separators (e.g. 11.104.400)."""
    if value is None or value == '':
        return '0'
    try:
        amount = int(round(float(value)))
    except (TypeError, ValueError):
        return value
    return f'{amount:,}'.replace(',', '.')
