# backend/features/offline_mesh/routes.py

from datetime import datetime
from flask import Blueprint, jsonify
from .service import activate_mesh, deactivate_mesh, get_mesh_status, mesh_state

offline_mesh_bp = Blueprint("offline_mesh", __name__)

@offline_mesh_bp.route("/activate", methods=["POST"])
def activate():
    state = activate_mesh()
    return jsonify({
        "message": "Mesh network activated",
        "data": state
    }), 200

@offline_mesh_bp.route("/deactivate", methods=["POST"])
def deactivate():
    state = deactivate_mesh()
    return jsonify({
        "message": "Mesh network deactivated",
        "data": state
    }), 200

@offline_mesh_bp.route("/status", methods=["GET"])
def status():
    return jsonify(get_mesh_status()), 200

from flask import request

# 🔥 Store active devices (in-memory for demo)
connected_devices = []


@offline_mesh_bp.route("/register-device", methods=["POST"])
def register_device():
    data = request.json

    device = {
        "device_id": data.get("device_id"),
        "lat": data.get("lat"),
        "lng": data.get("lng"),
        "timestamp": datetime.utcnow().isoformat()
    }

    connected_devices.append(device)

    return jsonify({
        "message": "Device registered",
        "device": device
    }), 200


@offline_mesh_bp.route("/devices", methods=["GET"])
def get_devices():
    return jsonify(connected_devices), 200

messages_store = []


@offline_mesh_bp.route("/sync-message", methods=["POST"])
def sync_message():
    data = request.json

    message = {
        "id": data.get("id"),
        "content": data.get("content"),
        "priority": data.get("priority"),
        "lat": data.get("lat"),
        "lng": data.get("lng"),
        "timestamp": datetime.utcnow().isoformat()
    }

    messages_store.append(message)

    return jsonify({
        "message": "Message synced",
        "data": message
    }), 200


@offline_mesh_bp.route("/messages", methods=["GET"])
def get_messages():
    return jsonify(messages_store), 200

@offline_mesh_bp.route("/analytics", methods=["GET"])
def analytics():
    return jsonify({
        "total_devices": len(connected_devices),
        "total_messages": len(messages_store),
        "emergency_active": mesh_state.emergency_active
    }), 200