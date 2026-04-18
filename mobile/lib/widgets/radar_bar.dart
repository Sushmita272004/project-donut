FutureBuilder(
  future: getDevices(),
  builder: (context, snapshot) {
    if (!snapshot.hasData) return CircularProgressIndicator();

    final devices = snapshot.data;

    return ListView.builder(
      itemCount: devices.length,
      itemBuilder: (context, i) {
        return Text(devices[i]["device_id"]);
      },
    );
  },
)