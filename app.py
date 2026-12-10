from flask import Flask, render_template, request
from run_verilog import run_simulation

app = Flask(__name__)

@app.route("/")
def home():
    return render_template("index.html")


@app.route("/calculate", methods=["POST"])
def calculate():

    # Get Matrix A and B values
    values = {
        "a00": int(request.form["a00"]),
        "a01": int(request.form["a01"]),
        "a10": int(request.form["a10"]),
        "a11": int(request.form["a11"]),
        "b00": int(request.form["b00"]),
        "b01": int(request.form["b01"]),
        "b10": int(request.form["b10"]),
        "b11": int(request.form["b11"])
    }

    # Run actual Verilog simulation
    simulation = run_simulation(values)

    # Display results on website
    return render_template(
        "index.html",
        simulation=simulation,
        values=values
    )


if __name__ == "__main__":
    app.run(debug=True)
