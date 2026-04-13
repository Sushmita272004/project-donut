# backend/features/offline_mesh/service.py

from datetime import datetime
from .model import MeshStatus

# 🔥 Global state
mesh_state = MeshStatus()


def activate_mesh():
    mesh_state.emergency_active = True
    mesh_state.activated_at = datetime.utcnow()
    return mesh_state.to_dict()


def deactivate_mesh():
    mesh_state.emergency_active = False
    mesh_state.activated_at = None
    return mesh_state.to_dict()


def get_mesh_status():
    return mesh_state.to_dict()