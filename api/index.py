"""Vercel ASGI entry point for ResearchMind."""
import os
from pathlib import Path

os.environ["SAVE_HISTORY"] = "0"
os.environ["VERCEL"] = "1"

import streamlit as st

app = st.App(Path(__file__).resolve().parents[1] / "app.py")
