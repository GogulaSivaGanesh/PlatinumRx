def convert_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60
    
    # singular/plural for hours
    hr_label = "hr" if hours == 1 else "hrs"
    
    # singular/plural for minutes
    min_label = "minute" if minutes == 1 else "minutes"
    
    return f"{hours} {hr_label} {minutes} {min_label}"

# Examples
print(convert_minutes(130))  # 2 hrs 10 minutes
print(convert_minutes(110))  # 1 hr 50 minutes