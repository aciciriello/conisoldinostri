# Aggiornamento del 30/11/2026 20:03

Esito: **ERRORI: alcuni dati non sono stati aggiornati**

## aggiorna_dati
**Errori**
- RuntimeError: https://openbdap.rgs.mef.gov.it/api/api/bds/data_e2?entrateSpese=2&anno=2013&fase=4&navigazione=2&dettaglio=0: <urlopen error timed out>
```
Traceback (most recent call last):
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 1357, in do_open
    h.request(req.get_method(), req.selector, req.data, headers,
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1386, in request
    self._send_request(method, url, body, headers, encode_chunked)
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1432, in _send_request
    self.endheaders(body, encode_chunked=encode_chunked)
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1381, in endheaders
    self._send_output(message_body, encode_chunked=encode_chunked)
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1141, in _send_output
    self.send(msg)
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1085, in send
    self.connect()
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1520, in connect
    super().connect()
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/http/client.py", line 1051, in connect
    self.sock = self._create_connection(
                ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/socket.py", line 865, in create_connection
    raise exceptions[0]
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/socket.py", line 850, in create_connection
    sock.connect(sa)
TimeoutError: timed out

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/runner/work/conisoldinostri/conisoldinostri/scripts/aggiorna_dati.py", line 41, in get
    with urllib.request.urlopen(req, timeout=60) as r:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 215, in urlopen
    return opener.open(url, data, timeout)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 515, in open
    response = self._open(req, data)
               ^^^^^^^^^^^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 532, in _open
    result = self._call_chain(self.handle_open, protocol, protocol +
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 492, in _call_chain
    result = func(*args)
             ^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 1405, in https_open
    return self.do_open(http.client.HTTPSConnection, req,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/opt/hostedtoolcache/Python/3.12.16/x64/lib/python3.12/urllib/request.py", line 1360, in do_open
    raise URLError(err)
urllib.error.URLError: <urlopen error timed out>

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/runner/work/conisoldinostri/conisoldinostri/scripts/aggiorna.py", line 35, in passo
    return modulo.aggiorna()
           ^^^^^^^^^^^^^^^^^
  File "/home/runner/work/conisoldinostri/conisoldinostri/scripts/aggiorna_dati.py", line 368, in aggiorna
    esercizi.append(esercizio(anno, fase, missioni))
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/runner/work/conisoldinostri/conisoldinostri/scripts/aggiorna_dati.py", line 94, in esercizio
    entrate_titoli = bds("data_e2", entrateSpese=2, anno=anno, fase=fase, navigazione=2, dettaglio=0) or []
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/runner/work/conisoldinostri/conisoldinostri/scripts/aggiorna_dati.py", line 65, in bds
    return get(f"{API}{endpoint}?{q}", opzionale=opzionale)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/runner/work/conisoldinostri/conisoldinostri/scripts/aggiorna_dati.py", line 59, in get
    raise RuntimeError(f"{url}: {e}")
RuntimeError: https://openbdap.rgs.mef.gov.it/api/api/bds/data_e2?entrateSpese=2&anno=2013&fase=4&navigazione=2&dettaglio=0: <urlopen error timed out>

```

## Bilancio interno della Camera
**Avvisi**
- dati del Senato fermi al 2025 (previsione): quando esce un nuovo bilancio interno va inserito a mano (il sito del Senato blocca lo scaricamento automatico; vedi README)
Nessuna novità.
