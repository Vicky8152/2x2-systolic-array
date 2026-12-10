import subprocess
from pathlib import Path

# Main project folder (one level above website)
PROJECT_DIR = Path(__file__).resolve().parent.parent

def run_simulation(values):

    try:
        # Compile Verilog files
        compile_result = subprocess.run(
            [
                "iverilog",
                "-g2012",
                "-o",
                "systolic_test",
                "module.v",
                "systolic_array.v",
                "tb_systolic.v"
            ],
            cwd=PROJECT_DIR,
            capture_output=True,
            text=True
        )

        if compile_result.returncode != 0:
            return {"error": compile_result.stderr}

        # Run actual Verilog simulation
        command = [
            "vvp",
            "systolic_test",
            f"+A00={values['a00']}",
            f"+A01={values['a01']}",
            f"+A10={values['a10']}",
            f"+A11={values['a11']}",
            f"+B00={values['b00']}",
            f"+B01={values['b01']}",
            f"+B10={values['b10']}",
            f"+B11={values['b11']}"
        ]

        result = subprocess.run(
            command,
            cwd=PROJECT_DIR,
            capture_output=True,
            text=True
        )

        if result.returncode != 0:
            return {"error": result.stderr}

        return {"output": result.stdout}

    except FileNotFoundError as error:
        return {"error": str(error)}