from dataclasses import dataclass
from datetime import datetime
from typing import Optional


@dataclass
class MeshStatus:
    emergency_active: bool = False
    activated_at: Optional[datetime] = None

    def to_dict(self) -> dict:
        return {
            "emergency_active": self.emergency_active,
            "activated_at": self.activated_at.isoformat() if self.activated_at else None,
        }