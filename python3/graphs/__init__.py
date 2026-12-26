# flake8: noqa: F401

import math

from .graph import Graph
from .list_graph import DirectedListGraph, ListGraph, UndirectedListGraph
from .matrix_graph import DirectedMatrixGraph, MatrixGraph, UndirectedMatrixGraph

MAX_WEIGHT = math.inf


class NegativeCycleError(Exception):
    def __init__(self, message="Negative cycle found"):
        self.message = message

    def __str__(self):
        return self.message
