Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.84.68
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797314575;
	b=XtITjEMHi/2c6Kes5nST865MVkfpETm2XPPPofaeuXzKSC1vWRFa0l7goTVblspuqFBZ
	 9sLhn1DFe4PHqPcWDSM+dH8DEbscaARWcuF8q5MDH8rXWBoK3pKZe4bV8d2gS5PrNRyDB
	 ST3ZGj+7B5ZPQ2NERrSDvCZp6szc1b8Ca2oWeG125mSHH73TNxl2vukFh2KmB2qpaaDLh
	 VPzyHgmPDwVmhV0ftSbZPDnj5FI3gDEtBH/2Rl9jTAPzg5eU/BIlpZRFcBYcBhFJapz5C
	 gn+vWf7vzx4OdWpebRvSoZcKv+mNDUkM6SBOt572XIISTv87iUb6JTzFwjIVhLXcvdQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314575;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:nodisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=msOsuMQgVoP2rd7hZ0qRUf084qIMeBUnQO9bkkGyWto=;
	b=EeEocvFL1ob0N+WsMyl1UdOOXbgnFOp1SujsDHqz9/+cl2pMkGxAVwLbx9zuKwRBX/MM
	 B1D/xsXZ+JNJ4f6QFSKjjHzrr5OfD9pUGcd4fpkSR3LBcS+3VikfVz2qXsPi8Fs6AXRYI
	 2GK80pVsRr5zpmgDaprRTDf8vE+ss+uTj895KPXiY5AVbp0Lio+O60s3hHNcdlA3D+ysm
	 cG8HV2nxusMt1fbzfx3pRVEa+/551u8+7jQmyhBWCAhoKFvziX61JFQSgyddap7ql3Upz
	 xFKT66sa/+/aFlcB196fB8wVHmsSCNqnq3GPSnJQQNXDF72ruvVqe88cifQIE+/J06w==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="b8/1At5J";
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="b8/1At5J";
	arc=fail smtp.remote-ip=52.101.84.68
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010068.outbound.protection.outlook.com [52.101.84.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E73606A31F;
	Tue, 15 Dec 2026 06:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=b8/1At5J;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=b8/1At5J
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=k8yeVKJp3PVCn7EGHg1z48U4znrKfVNQIneo0tGl3L+ERy/YDDZqRzzXG9nqB/C7dH1r8MNCE4W5EKouGzwgFaF6EszZ7LSLgdWaOtD30DKB1jIMY3+kYmKDh9l8aBPycsQY+FW/NeDowDzgT9mjvL0SJq3YBx8QJ5XbPX0usGHjs2s/NCnO0siLyPjiupsuOk7vP8CZVQ3oKmhX0QxyNpFMQIAbaSi2B2askcMz1zNNdD6tNoVi5QqCj/SJVZS+tCzCNCz3LJGvqM5uPmO6gT9wj0VRfRGGTxOBYDY5+U7kYII/FZYQoVNMQEh+65EIWbgLjGov8y+6q/ehSbOYHg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=msOsuMQgVoP2rd7hZ0qRUf084qIMeBUnQO9bkkGyWto=;
 b=bFbfqyV0aWcrF0heIIrC1FE4NSoeU7u14o/NtvRVB8PYtOlgPqgij1WEuKlf1rhRefM3ICCGAwQ4WoXCwFZ9wp0qTI55mCe13gAfH+bOm/Fg4gabaSP9d5vxk4iF7aE0g7nKepyoeSwsK4qVWniAkWEorVHIgkpmofUZobaODDwAH5bSeed+MMQRkdik/0tKNCtPPUe6hEhudCJ3CCMPhIb+MQvn6aDZVSz68NkP5S2cLqZ0viYcj9Htlf1s03k5oMuYdGwdz/v6CdvimghowrsH7PrZyWTUrtgqPui6hoUOBw0llKbMsq9eiNNQaFZDrsKIHZCl15f2RCwJ7UTEEQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=msOsuMQgVoP2rd7hZ0qRUf084qIMeBUnQO9bkkGyWto=;
 b=b8/1At5J5WnXYnlXGrh0CMatpfnPVrPiAIpoRPsykd12I/rpV/t0yz2B+onEpzCJ+Iekp3vs/R42gvX0150cLv5FpuCdmhVTzMwR5P1P93jLq+hiBJejd3g5pEY/Pp06miKbm4YRfC2dM8wK0K6pocJR084L6C4GiZSxPZ0pYFE=
Received: from DU7P189CA0001.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:552::27)
 by AS2PR08MB8880.eurprd08.prod.outlook.com (2603:10a6:20b:5f7::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 06:02:45 +0000
Received: from DB1PEPF000509E4.eurprd03.prod.outlook.com
 (2603:10a6:10:552:cafe::3a) by DU7P189CA0001.outlook.office365.com
 (2603:10a6:10:552::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 06:02:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509E4.mail.protection.outlook.com (10.167.242.54) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 15 Dec 2026 06:02:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=czpufPfku77HAqNUnWfeKQdi92kjvzi2LrW6puZJdKO7A2uG9rEMZWY6IjjSON+jWhXmdYEL4M8Con0xcyTRoIlQ1FoQ9d/lBOJ2JtpLcY98lfGJ8pdbUU+aH5harZ+VxHs74ZDHHSPyBoxds63AUbKonT/2RWLXsVrKsbriW+3Hy3lcYDMqIZTpsYUpdioqu5Blo5gxp+oYD8U2GmEHumTuux/txocS1YznPFyp+bykzNOdqnVVIGCq7oxX9w3Poi47O+kGNWT23Ti0syYgX1Zt8QYHoE9HWxPXov64sBD8cjuljN6RSyBfOVx8MEs+SIKHcU8l5BS/R1EHokL9Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=msOsuMQgVoP2rd7hZ0qRUf084qIMeBUnQO9bkkGyWto=;
 b=wV92JJLNLIYW98sVyTUgTYlKRIZ/WwCQ6em1pB4gEzQ4omSWrBnzvRiVN00Aw39D39serUYFhaL5M2spbxH4RD9qMfKvIgqiOFOhY41tTbUjr6uVu2EvR0maZLb8rR7EGt5TNE4wuSNMrgnhpvIXUczfYWeAQd95549TQqhpCkOkkLFUkjtNT9Ij/YYlfpTHtnmnojLOzsvAH9JUJhv3uydX7Uhom3fOiUREk6uaN8F7x6Xw5RcslEJ5YZgl0TkVI6+exxjXUQai5EA7OredMitnorUBPwWMDbk8cKyIvYy6aynLoHcB6NxfbWKclhnQgf50Fa97eIrbjdLfBFXh3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=msOsuMQgVoP2rd7hZ0qRUf084qIMeBUnQO9bkkGyWto=;
 b=b8/1At5J5WnXYnlXGrh0CMatpfnPVrPiAIpoRPsykd12I/rpV/t0yz2B+onEpzCJ+Iekp3vs/R42gvX0150cLv5FpuCdmhVTzMwR5P1P93jLq+hiBJejd3g5pEY/Pp06miKbm4YRfC2dM8wK0K6pocJR084L6C4GiZSxPZ0pYFE=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by PAWPR08MB8815.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 06:02:07 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 06:02:07 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Sascha Bischoff
	<Sascha.Bischoff@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Joey
 Gouly <Joey.Gouly@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui
 Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, Steffen Eiden
	<seiden@linux.ibm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rt-devel@lists.linux.dev"
	<linux-rt-devel@lists.linux.dev>
Subject: RE: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
 separate lockdep class
Thread-Topic: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
 separate lockdep class
Thread-Index: AQHdiulcvCoTgiFMnEqQXKb1OSbIw7dbGfoAgAC3vzCAARfhgIAAsKQA
Date: Tue, 15 Dec 2026 06:02:07 +0000
Message-ID:
 <AS2PR08MB97869EA200D80B59F3939235F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261213100043.741587-1-justin.he@arm.com>
	<20261213100043.741587-2-justin.he@arm.com>	<878q1tnqd1.wl-maz@kernel.org>
	<AS2PR08MB9786959E3B6B9B8D24187B4FF7502@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86fqvzvfii.wl-maz@kernel.org>
In-Reply-To: <86fqvzvfii.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|PAWPR08MB8815:EE_|DB1PEPF000509E4:EE_|AS2PR08MB8880:EE_
client-request-id: 83887283-fb48-45cb-b0f0-f042aee4f02f
request-id: 514a11b7-bd33-4884-91a1-08df5a70f317
X-MS-Office365-Filtering-Correlation-Id: 744e37b5-cdf9-4de0-01c1-08df5a7109ac
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|376014|7416014|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|22082099003|18002099003|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 jJ8opvUsA/mgnIZjRvjC4kYOWLmtIuo3RhUVRqHckaHCPiZtcBNlvmAgj97+PUcndTwbBsHT3xlPoX7fazvqpXb0AOpLUmDYvgcVf0M0LOmJqt1ktsDXYdIURTZsdZcDz8KTl5ixGRdpWAjNg7xu11jbGuZlxw08kDh8V6KLePz6YqpqLjaZaJY0bbAEufO4ezFqRHbxBTyjaPTE/00CGPNvx+gxQPOHL0X8TruLEv8RVGy8oeeZkpeTUjLzMlU99SlQEvdEFuHOURkegRkgcN+NzUDhbXdA/lhfLCEwYNRoHa9/DFWMH9zOkfUtWoafbg6CC7QAKsz21kJ6asXZYKwbsRwmiiOasWORdy36ECq63WbmtF+GwMsfy/gGNhdy9hfggaYtSsQNlwi0D3s88b04jlCT07NtAgbY2ie7vSOXyUej9FpUtzzmquftoIGnkxnddvDh44BFyUFXDjinOJiVhfUQpWkSVHzNJpie098skk8Hin+9HHW37X3Vn7Z8GKqhocJpHu9WozqQWDRwQtJ1XU+SGGcsuHG+zrIp1vqUdd1XWBrVpCkQTuiCq2cXBd3jzLtFlXYx0cKvxSXteE5++C0ZgMXNg/dlGmTkinkgYPOuaSvZotnfK5pmYtzY0fvQxV3Cvf6kH5XmnaRC/s3CY9X3xI9fly52DXxS4W6WGMXwy4CKtsIkr5Yyi9pzY4Jhvr5L6mX1jUNqp4Wj3cbutTYinZXhvF4jV0UlUfY=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 OFKZCGFH2jaALLBa5+KGAmiJeqe/kwGooe5QNxWxvsHSB4E0rl2pjerk56upO7Z96qNtD5FtJ9YUEKHaHRklV0SB1aCltNTYFzRd3kHszf//5gTMbxnQhtwkcS621M+2wUDuIheK91xL4K0ChM7Rp+Y4ygrTFe1hPTnX0No2KudAVS4sv1X8ND/VhrUndATd2JIMXzVOIyaWDAfcBsOn0r+Z+kqp562uHKhS3nJcqsYFZKu5cUUXk+8C8qD5Dl7+lL2OcvUdZIgVEgJHOo4ugDTOW2VfrlylCYqxXZE1K+cuHnNwpOFWBGVBPZ/vUhjs9MFF1IKeoSB39No+cQ9Qwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB8815
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509E4.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	514a11b7-bd33-4884-91a1-08df5a70f317
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|35042699022|82310400026|36860700016|14060799003|23010399003|1800799024|56012099006|11063799006|4143699003|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OriRlPvt9V0APdIvv1I1BoBfOsbbCgP1q4ZcX2X/YlRgqr74dPYAAnpkWh1SQuBf6ZI3i0l1x+RNSe8OqNi1mcNd7NBzM/i8hwFVJPVL14nWjOg8uDEjuiURWyk+h9sT+lQTDCvGq73NoigoZJtQLrZg/ErWXOl0UYfZkTbFJGslRxHrs8c4NmxsQkb8V+tXnzuKk38PyIpXfT7EtskuxGTMdB8JljzMQLNvj0D7TbMR89y/IxibNtRVJKlS4mGeqcJ6It1oCZ1huJQe0yWjlE4DwfZY13qFPy1JGGfNRAoeHrotzNVY0RpQtVvH2xmV46NU1c4dKbEOlBfOEVC7nbgkLbeAkxeFRmh/BejL0R25tp9jPr5xAeyW97RkFXShr7C+KhNQ649k+B9O9zcYOzUgw/bian+R9hubxxbWHBFqXKdbKf7W1/IjGqWtTm7XTWhpcLjz+wMYJTcszhe3xM4c8t8435XpS9JHXw7AihZtHlvuEjhgToWL90AJfTQZ0sS7BK99UJrAY2RWptt/y5J9oFPbP+EDk2TAbIIKmJoWHiTDJ1jts1I5ktR47fK4JX6J08iCKN/tudvzwYqViF8xv4+BlwtqtG4+Jnli8Cltte6/bM7/DouBf9KCjQ6zJEXRBty2fVUDShC65iN3+jMm5BFCuxOk8LbNVv9246T0A9p4qyXKZMBltx9d0cGeWFh+vF4YKxVh/BiqUsfK7w==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(35042699022)(82310400026)(36860700016)(14060799003)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8mPBSV9nGAnMSqMkvfhElg9A/0wnvrpT5NG1NHFp2QH54fzyYNV5wwlu4UUnr7dRaS3FXs7a/hhCEnZ67c7xtCpCYy1nA8OPCELvVRK0Nhh2MmO5Falj+zk0lE/pYYhyz3IabWDMuLGFs7TmKirUPqkpz9qkUJWJ8mEFjAjdU+Lk7b7d9qR9m5w4lr4RgTcAfyZLRSO2erB6gNOowVlMuuLFcQ5t/8YUzwGCKhj6owY5MU+XGJHLAA9HsZcq5+cQcE+T7qqrP0cSUJtEF7TCTxvgeyYwecLUl3FeAa9pa4ISxqpDtzYShQwqibIKVpk78hrOPkgMI/FihP55XrCjQFt2fGBoQdPuMcUhkl48iEFd5HR2LA8wBWh+qzfBJwBWJvUyBHQpQMvDwhRbX+Jpktlmwth8TiFvBf7FHi9yF9FqfpKoeMpl3usHD0W7TpmV
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:02:44.8833
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 744e37b5-cdf9-4de0-01c1-08df5a7109ac
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509E4.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB8880

Hi Marc,

> -----Original Message-----
> From: Marc Zyngier <maz@kernel.org>
[...]
> Which reproducer? I can't see any. If this is something that can be
> triggered easily, please share such reproducer.
>=20

Sure, here it is (on a GICv5 FVP with CONFIG_PROVE_LOCKING=3Dy):

1. Loaded the module below against a movable SPI (e.g. the pl011 UART IRQ)
   to register an affinity notifier and toggle its affinity between CPUs
   0 and 1, recording irq_desc_lock_class -> p->pi_lock -> rq->__lock.
2. Ran the KVM vgic_v5 selftest pinned to CPU 0 alongside a busy loop
   (e.g. `taskset 1 sh -c 'while :; do :; done' & taskset 1 ./vgic_v5`)
   so kvm_sched_out() -> kvm_timer_vcpu_put() close the cycle.

--- affnotify_test.c ---
// SPDX-License-Identifier: GPL-2.0
#include <linux/cpumask.h>
#include <linux/interrupt.h>
#include <linux/module.h>

#include <linux/workqueue.h>

static int irq =3D -1;
module_param(irq, int, 0444);

static void affnotify_notify(struct irq_affinity_notify *n, const cpumask_t=
 *m)
{
}

static void affnotify_release(struct kref *ref)
{
}

static struct irq_affinity_notify affnotify =3D {
	.notify =3D affnotify_notify,
	.release =3D affnotify_release,
};

static int __init affnotify_init(void)
{
	int i, ret;

	if (irq < 0)
		return -EINVAL;

	ret =3D irq_set_affinity_notifier(irq, &affnotify);
	if (ret)
		return ret;

	for (i =3D 0; i < 4; i++) {
		irq_set_affinity(irq, cpumask_of(i % 2));
		flush_work(&affnotify.work);
	}
	return 0;
}

static void __exit affnotify_exit(void)
{
	irq_set_affinity_notifier(irq, NULL);
}

module_init(affnotify_init);
module_exit(affnotify_exit);
MODULE_LICENSE("GPL");
---

> >
> > > > notifier work under its descriptor lock, closing this cycle in lock=
dep:
> > > >
> > > >   rq->__lock -> desc->lock -> pool->lock -> p->pi_lock -> rq->__loc=
k
> > > >
> > > > The timer PPIs have fixed affinity and no IRQ thread to wake. Give =
them
> > > > their own lockdep class in kvm_irq_init().
> > >
> > > Honestly, this commit message makes no sense. What is the relationshi=
p
> > > between taking the PPI desc_lock to clear the active state and some
> > > random device IRQ changing affinity?
> >
> > On sched-out, KVM takes the timer PPI's desc->lock while holding
> > rq->__lock. When the UART IRQ changes affinity, the IRQ core queues
> > notifier work while holding the UART IRQ's desc->lock. Queuing the
> > work can wake a worker and take p->pi_lock.
>=20
> Again: how are the two related? Why is the pi_lock problematic here?
>=20

Both descriptors share irq_desc_lock_class. Changing the UART IRQ's
affinity queues notifier work under desc->lock, and __queue_work() ->
try_to_wake_up() takes p->pi_lock (which already nests above rq->__lock
from wake_up_new_task()). KVM taking the timer PPI's desc->lock under
rq->__lock on sched-out closes the cycle in lockdep.

> >
> > The two descriptor locks share the same class (irq_desc_lock_class).
> > So lockdep combines the two paths and sees a cycle through
> > p->pi_lock back to rq->__lock. The timer PPI has fixed affinity,
> > so it can't trigger that notifier.
> >
> > > Why is it something that needs to
> > > change in the KVM subsystem? Why aren't other GIC implementations
> > > affected?
> > >
> >
> > Only the GICv5 path clears the host timer PPIs' active state in
> > kvm_timer_vcpu_put(). At that point the scheduler still holds
> > rq->__lock. On earlier GICs, KVM updates the active state on
> > sched-in, after finish_lock_switch() drops rq->__lock.
>=20
> Why can't GICv5 be moved to the exact same model?

It can. I'll drop the lockdep class patch.

Host timer PPIs are not used by the host itself, and timer_save_state()
already disables the timers on put, so we can drop the two
set_timer_irq_phys_active(..., false) calls from kvm_timer_vcpu_put().

The only path that relies on them being unmasked is switching to a
GICv3-on-GICv5 guest: timer_irq_set_irqchip_state() passes
IRQCHIP_STATE_ACTIVE through to the parent, which updates the active
bit but leaves the PPI masked. Calling irq_chip_unmask_parent() on that
passthrough path after restoring the active state handles it.

>=20
> >
> > KVM already knows which PPIs it uses for the timers. Giving them
> > a separate lock class in kvm_irq_init() leaves all other per-CPU
> > IRQs alone.
>=20
> To me, this looks like papering over a more fundamental problem. What
> if we have interrupts that are not PPIs that need affinity update,
> such as (oh wait!) the doorbells?

That's what patch 3 is for: keeping the vPE non-resident while IN_WFI
is set preserves the doorbell request across preemption, so a sched-out
after migration during WFI returns early without calling
irq_set_affinity() under rq->__lock.

What do you think?


___=A0
Best Regards,
Jia He (Justin)
