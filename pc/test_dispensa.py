import os
import sys
sys.path.insert(0, os.path.dirname(__file__))
from dispensa import suggest

DATA = {
    "pantry": ["pasta", "aglio", "olio"],
    "recipes": [
        {"id": "a", "title": "Aglio e olio", "needs": ["pasta", "aglio", "olio"]},
        {"id": "b", "title": "Matriciana", "needs": ["pasta", "passata di pomodoro", "guanciale"]},
    ],
}


def test_full_recipe_first():
    ranked = suggest(DATA)
    assert ranked[0][2]["id"] == "a"
    assert ranked[0][3] == []
    assert ranked[1][3] == ["passata di pomodoro", "guanciale"]


def test_case_insensitive():
    data = {"pantry": ["PASTA"], "recipes": [{"id": "a", "title": "A", "needs": ["pasta"]}]}
    assert suggest(data)[0][0] == 1.0
