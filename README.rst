PlutoPrint Samples
==================

`PlutoPrint <https://github.com/plutoprint/plutoprint>`_ is a Python library that turns HTML
and XML into PDF documents and PNG images. This repository holds samples of what it can do.

Each folder is one sample, with its sources, fonts, images and the generated PDF:

- ``invoices``: three invoices, written in HTML and CSS
- ``tickets``: four event tickets, written in HTML and CSS
- ``newspapers``: two newspaper front pages with multi-column stories, written in HTML and CSS
- ``charts``: a page of bar charts drawn by Matplotlib and loaded through a custom resource fetcher
- ``qrcard``: a card of QR codes made with ``-pluto-qrcode()``

How to generate the samples
---------------------------

Install PlutoPrint and clone this repository:

.. code-block:: bash

   pip install plutoprint
   git clone https://github.com/plutoprint/plutoprint-samples.git
   cd plutoprint-samples

Render an HTML sample with the ``plutoprint`` command:

.. code-block:: bash

   plutoprint invoices/invoice-1.html invoice-1.pdf
   plutoprint tickets/ticket-1.html ticket-1.pdf

Run a Python sample from its folder:

.. code-block:: bash

   cd qrcard
   python qrcard.py

The ``charts`` sample also needs Matplotlib (``pip install matplotlib``).

License
-------

See `NOTICE <NOTICE>`_ for where the fonts come from.
