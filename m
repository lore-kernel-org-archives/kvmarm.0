Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810172;
	b=3N7KY5yPWdZFQZrpr0Rp0eFwy2/wwYk0lUHMn2JX+uPHPjp5isojtpvrZeeDQq9pIrBs
	 Ozo82UlffZnIhTEZvgNqGFx5sBOuWF7Rr2MwuXtCIRcDYwasLsTZVv3H7j3Oxn55rmG8p
	 g7N1VHQnWEdszNBBTNgo+Ob0/EKATd2s208ErXNeO6am5r+rBtoaSRMut4hd43M5viErd
	 +lMEJn26XmrC7GJC1Fh8C+8dvpOGJ1akH8QsU2AS8RWSd5T4P9PXxmLBcyqRgVhuT8TCo
	 t1ffx1RMVbwE4zI7G6fOWLtcFdB6k9EVJYI9gSHCa18rpOl2KJ0G89niDR9kEpuYKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810172;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=4ogtgc85nm5/gx8AaqDjBsjYxM7ze2zHPcsURgu1+kYTC3+M64B0dpWHX7/Dp6j2yYnp
	 JB0OfaftOz8G1G7+RsB0ZVH3K5niI3cxu+nX0Au8Bwzh8req4s35a4c4ccvPfwUVxEC7Y
	 BfpA/bKs0dC+tda8deNl1i8rVnM4keiDkPVEnXr9X2DRswM0vBl/LaJkaEQ4RAklCFhaB
	 KjvWddpnMNaYeg4BFrI8vcHEJKLs8IBZFO7XN+MJnSj3ZqC/+VRO6YHQppoclUHq2pIKr
	 L2dptWuIIrT2h/h5GCsDup/YimfHREvVrMtM7JGSquvsbzIvycpHdANHd5ucEsD2p8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VM4lfTAi;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8202606A31D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 09:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8202606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VM4lfTAi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810170;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=VM4lfTAi1pxvBU5lrImvn/bxCkQOW3cCXAU6sraaSL4hxCWzdQDJYk6doYlGnXTz
	UiTUaB5AqIbQK+/XFlPIaeF3v6pyqxojEnYi1Hxcgkzn4z4atjUm4k5bTUH050ZaAzq
	TcPASIIX+4HNIygqGxSblDiS0d2k2s9fqbDV3kY0=
From: Customer Billing <support@mslogicmx.net>
To: kvmarm@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8D?=
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3b6180-5866e0d2-699b-4667-836c-1da1a1facf05-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:56:10 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
