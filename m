Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893254;
	b=kgGqZwHMvNIM/3z7eeRqVKYMq3haEgz7LhwJrIRexLUKKoqRKaPUBGgjgj/0emU4C+sV
	 n+CM3GRtJ6POWjyRVQak5iLekfQyQjoqVs0wW+n0xEV9e0m9FRWgieSh6ptUV7ctDIv4P
	 4TyRmiolyROxaNQAX1B2QiknbJiHnvZ6Nuz//3Hq8AXDhkP71dvMw7gVdNkh9L1Qje6Ct
	 AYPDUkK3rSfHo+g9WM7GNkJNEaKXcr7GV2/4DEdSeSK+lHIi4MyXDhum22KFxNPGNyaQ0
	 HjjKOEkvZI7NhnuOTz3Sb6TcXVdJBYkDZ4mXuEucyM1lPkOerQpY1H4Miqw6U/K5jZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893254;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=YSgMtTcUm+47K9LH2qCXLurDUmuMnhBSG5139s1+RD8so6mxQhwXF61AApm05olZUeb9
	 W7QYom6wJ1OeaCoAbC7UqnBTPwZ+QAyq+E9r5UtkeTho5HZRvPOqPDERJJbIVBz1A3BLE
	 +O/izhynOMO95dNWuRAveeC7NTmZnDkYTRBBfJkc0hxD0++l0g6ejSlkH1RWgXm4UaXjc
	 Qet4PTBn9/dhLdgveplVotq8BeUMJLvpxUMfO8aJOkYQPTwi/oB1wom7QTjhtaWTiYHZU
	 aRZOdQcI7ODWoqV/qzMJZvQnuQm1tnDlKm/wOwhRss1VQC9vOa6V4NZExqjP0ksSB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=ftKVjUW2;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=fND3Uq1h;
	arc=none smtp.remote-ip=23.251.234.101
Received: from e234-101.smtp-out.ap-northeast-1.amazonses.com (e234-101.smtp-out.ap-northeast-1.amazonses.com [23.251.234.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A22606A31A
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 09:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=ftKVjUW2;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=fND3Uq1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796893252;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=ftKVjUW2K/h/0nEMtLwUQHNvBy6A4h7ruh+YZ7Jg2FSTlU0iBkUUsTaFvI/u1/Az
	acHvzAPC0Qm+BHlpsk3P+a3Sz2r1SSYIHdq+tS6vYNnjGwsORzQXiRHGk1+1tPsWPxi
	OsbvWscxVl2xTz5ejAYrLAN7QG9GUnBDwmHZaP5/2rhdRPLEb2UR3gkd+6tPKDkYDdU
	WFao6D1s+9qg8SFfagfBSGPIXpHIjzuL7qDklEcKE/PNuwrCT3Kc5OkRhwZkNzdQlR+
	K7e2PRXJ6r9F65AzYhMo9JFNe57k+I/JL6JMxO4muJ/x562ZoGL4bib3XciGCIhTUwF
	XmqwPGc0MQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796893252;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=fND3Uq1h04oW/7cn7nmDEt29x1uYimwzgzudUSHil8sDvp0BTkOJf2byUsWKk2GF
	moa3bwUMr3WillwZFRJtNJtt/SpSloPQPKf44Wyu30gmkeFKGHyW/V6uMkePzfrn711
	RGDiEPPvdhgnytD/DbZvvWzaK5omS6NmeDf1s3Vc=
From: Customer Care <care@chinamailservice.com>
To: kvmarm@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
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
Message-ID: <010601a25f2f1afc-7f3d80de-0bda-441a-9b24-c17729b07960-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:00:52 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.101

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
