import csv
import os
from collections import Counter


def load_data(file_path):
    """Load satellite mission data from a CSV file."""
    try:
        if not os.path.isfile(file_path):
            print(f"Error: File not found: {file_path}")
            return []

        with open(file_path, "r", newline="", encoding="utf-8-sig") as file:
            reader = csv.DictReader(file)
            if not reader.fieldnames:
                print("Error: The CSV file is empty or has no header row.")
                return []

            rows = list(reader)
            print(f"Data loaded successfully: {len(rows)} missions")
            return rows

    except (OSError, csv.Error) as error:
        print(f"Error loading CSV file: {error}")
        return []


def get_number(value, default=0.0):
    """Convert a CSV value to a number safely."""
    try:
        if value is None or str(value).strip() == "":
            return default
        return float(str(value).replace(",", "").strip())
    except (TypeError, ValueError):
        return default


def analyze_mission_status(rows):
    status_count = Counter(
        (row.get("mission_status") or "Unknown").strip() or "Unknown"
        for row in rows
    )
    total = len(rows)
    successful = status_count.get("Success", 0)
    success_rate = successful / total * 100 if total else 0

    print("\n--- MISSION STATUS ANALYSIS ---")
    for status, count in status_count.items():
        bar = "*" * min(count, 50)
        if count > 50:
            bar += f" ({count})"
        print(f"{status:15} : {count:3} | {bar}")

    print(f"\nSuccess Rate: {success_rate:.2f}%")
    return status_count, success_rate


def analyze_launch_year(rows):
    year_count = Counter(
        str(row.get("launch_year")).strip()
        for row in rows
        if row.get("launch_year") and str(row.get("launch_year")).strip()
    )

    print("\n--- LAUNCHES BY YEAR ---")
    for year in sorted(year_count):
        print(f"{year}: {year_count[year]} missions")

    if year_count:
        busiest_year = max(year_count, key=year_count.get)
        print(
            f"\nBusiest Year: {busiest_year} "
            f"with {year_count[busiest_year]} missions"
        )

    print("\nYear-wise Chart:")
    for year in sorted(year_count):
        print(f"{year} | {'#' * year_count[year]}")

    return year_count


def analyze_mission_types(rows):
    mission_count = Counter(
        (row.get("mission_type") or "Unknown").strip() or "Unknown"
        for row in rows
    )

    print("\n--- MISSION TYPE ANALYSIS ---")
    for mission_type, count in mission_count.most_common():
        print(f"{mission_type:25} : {count}")

    return mission_count


def analyze_satellites(rows):
    total_satellites = 0
    max_satellites = 0
    max_mission = "N/A"
    valid_rows = 0

    for row in rows:
        value = row.get("satellites_on_mission")
        if value is None or str(value).strip() == "":
            continue

        try:
            satellites = int(get_number(value))
        except (ValueError, OverflowError):
            continue

        total_satellites += satellites
        valid_rows += 1

        if satellites > max_satellites:
            max_satellites = satellites
            max_mission = row.get("mission_name") or "Unknown"

    average = total_satellites / valid_rows if valid_rows else 0

    print("\n--- SATELLITE COUNT ANALYSIS ---")
    print(f"Total Satellites Across All Missions: {total_satellites}")
    print(f"Average Satellites Per Mission: {average:.2f}")
    print(
        f"Highest Satellites in One Mission: "
        f"{max_satellites} ({max_mission})"
    )

    return total_satellites, average, max_satellites


def analyze_company_cost(rows):
    company_costs = {}
    company_counts = {}

    for row in rows:
        company = (row.get("company") or "").strip()
        if not company:
            continue

        cost_value = row.get("mission_cost_million_usd")
        if cost_value is None or str(cost_value).strip() == "":
            continue

        try:
            cost = float(str(cost_value).replace(",", "").strip())
        except (TypeError, ValueError):
            continue

        company_costs[company] = company_costs.get(company, 0.0) + cost
        company_counts[company] = company_counts.get(company, 0) + 1

    print("\n--- AVERAGE MISSION COST BY COMPANY ---")
    for company in sorted(company_costs):
        average_cost = company_costs[company] / company_counts[company]
        print(
            f"{company:15} : {average_cost:.2f} million USD "
            f"(Total Missions: {company_counts[company]})"
        )

    return company_costs, company_counts


def save_report(
    rows,
    status_count,
    success_rate,
    year_count,
    mission_count,
    total_satellites,
    average_satellites,
):
    report_path = os.path.join(os.path.dirname(os.path.abspath(__file__)),
                               "final_report.txt")

    try:
        with open(report_path, "w", encoding="utf-8") as report:
            report.write("===================================\n")
            report.write("SATELLITE SPACE MISSION ANALYTICS - FINAL REPORT\n")
            report.write("===================================\n")
            report.write(f"Total Missions Analyzed: {len(rows)}\n\n")

            report.write("1. MISSION STATUS:\n")
            for status, count in status_count.items():
                report.write(f"   {status}: {count}\n")
            report.write(f"   Success Rate: {success_rate:.2f}%\n\n")

            report.write("2. LAUNCHES BY YEAR:\n")
            for year in sorted(year_count):
                report.write(f"   {year}: {year_count[year]}\n")
            busiest_year = (
                max(year_count, key=year_count.get) if year_count else "N/A"
            )
            report.write(f"   Busiest Year: {busiest_year}\n\n")

            report.write("3. MISSION TYPES:\n")
            for mission_type, count in mission_count.most_common():
                report.write(f"   {mission_type}: {count}\n")

            report.write("\n4. SATELLITE ANALYSIS:\n")
            report.write(f"   Total Satellites: {total_satellites}\n")
            report.write(
                f"   Average per Mission: {average_satellites:.2f}\n"
            )

        print(f"\nReport saved successfully: {report_path}")

    except OSError as error:
        print(f"Error saving report: {error}")


def main():
    # Look for the CSV file in the same folder as this Python script.
    script_folder = os.path.dirname(os.path.abspath(__file__))
    file_path = os.path.join(
        script_folder, "cleaned_satellite_missions.csv"
    )

    # Also check the current working directory.
    if not os.path.isfile(file_path):
        current_folder_path = os.path.join(
            os.getcwd(), "cleaned_satellite_missions.csv"
        )
        if os.path.isfile(current_folder_path):
            file_path = current_folder_path

    rows = load_data(file_path)
    if not rows:
        print(
            "Exiting project. Make sure "
            "'cleaned_satellite_missions.csv' is in the script folder."
        )
        return

    while True:
        print("\n===================================")
        print("MENU - Choose Analysis")
        print("===================================")
        print("1. Mission Status Analysis")
        print("2. Launches by Year")
        print("3. Mission Type Analysis")
        print("4. Satellite Count Analysis")
        print("5. Company Cost Analysis")
        print("6. Generate Final Report File")
        print("7. Exit Project")

        choice = input("Enter your choice (1-7): ").strip()

        if choice == "1":
            analyze_mission_status(rows)
        elif choice == "2":
            analyze_launch_year(rows)
        elif choice == "3":
            analyze_mission_types(rows)
        elif choice == "4":
            analyze_satellites(rows)
        elif choice == "5":
            analyze_company_cost(rows)
        elif choice == "6":
            status_count, success_rate = analyze_mission_status(rows)
            year_count = analyze_launch_year(rows)
            mission_count = analyze_mission_types(rows)
            total_satellites, average_satellites, _ = analyze_satellites(rows)
            analyze_company_cost(rows)
            save_report(
                rows,
                status_count,
                success_rate,
                year_count,
                mission_count,
                total_satellites,
                average_satellites,
            )
        elif choice == "7":
            print("Thank you! Project Completed.")
            break
        else:
            print("Invalid choice! Please enter a number from 1 to 7.")


if __name__ == "__main__":
    main()
