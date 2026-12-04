Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.35
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796348840;
	b=SulNip9s5PqEClJpO9yH/P0SJuVJnWHFi+6UHh2SYKAWIHERqZV5DcMjTJNEiu143G+/
	 TdjyN14YXdXCUyiBCMcVVjcWZGDgbv/UJuy1LyKDsnROZ+2svWAj07VIwQhxMazjxkSBO
	 nRn6XfJD1V7bpQkTd04xitfLjolJehOoCeG8owtFTpvH2WnF6WOzNL75HdzaOG2NGTENG
	 3RaSReKgmc58SEdwvnbUakTItSQkr8Yh3VDblzmEE0pQnaUsTEZOBPXDddrfueeEcnfYB
	 3yteUBd9hzZb31a+mwLgP7GjWr2izzu+yiSKpNXgQ9HvUnTZ4OLiFrDjfDLVPa/WDkA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348840;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 nodisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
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
	bh=ylv2LftNni6SeW8nCpLMD8/wS5xUS6fWtv9U09Vj+BM=;
	b=AXKbyF5uJgjR+BPNoQomXKE36kWD1lNxpWuzotCvTp7g879WDUKfULvQtZ1yekmCP1EY
	 0ijrdFArP3n5GmachyUOlvgWurG5UJY856Lm7ZzM6r0SURNjm2aT2jL2s0iFwP2ZhLYoy
	 ZlIp/f7RPo4/47dfVQoX06cj3P5WwjOeaszX2oSwFGPj93MW5PHSw66nf0wY5U/ixtcAi
	 t6defFiHeQvKL8IILbZHXVi7Y5XqnCpe3+Ft6Bh8wfw1eUUVuP4EKqcVaMV9AtsoMUq2W
	 9iWNQLX7clhYrnX2w2zqmqBWjk7XOqIe2rYDQxCDX1EXHtcunbA1f53zCMYX7OrFJxw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iCmZuOHI;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iCmZuOHI;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.35
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011035.outbound.protection.outlook.com [40.107.130.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776AA606A32C;
	Fri,  4 Dec 2026 01:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iCmZuOHI;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=iCmZuOHI
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=CTo7Nh7Um3Wgzw411xzkFPA+Bf7BPODykXFo6hSLBL8Fbu9F9jrE9Lnl0cY5jlpYXezMsjC2k+tLorF63Q5zd/cRVQwFVUnU/Q8t3ZT2ASfphCIX12PP6sfn5Ix8VQyk2YrZ+0U2ldvAG97lxTaUdV/IrF3V0fN97ser36v+pi9ly+fVvoVlHyCsvzxOnSw4tncf09UeIQUKmjKyKKAcfXxrRP0ll1wI1Dl4KBVABt2QMQ0P/+/rRirAdw4ZreP7c6/ndNPv+wUlG+IWauHI9Z1HliMOHpwcozzOMx9gu0uteJGZa0aRYynj2R1FaxKQ3ozZWsNze8tCkKJJkkpEWg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ylv2LftNni6SeW8nCpLMD8/wS5xUS6fWtv9U09Vj+BM=;
 b=HzTMGd7ERsvWozSiPGkxYJJgMP9VvJbfyRwtrjgj96EfVfW+uKihhaskn83O2Nh3OXcVAcFcgi9CRGCvXcz7UNCFgdEW84FTNjZcKdoUY8ZJkASHQ+HwYwIyHHYOO10cXHhPx2cLrDDOIPhq8O+JZjYK1bBVyNvilEsO8Ul9oR/whqj/eqFfhiBAYQQnJm+Eriq7wrzjoQMSv1BjKarLI1dYzWwFBPlYMiE0w8wKbNFfPz4DRhXjNdPs+uwQbXi8qp/BmPxEqGyZa1bQkcPYVzbVUu1BhlgQHwCM+xvZ2hXyPzZJgTKYBiQEtnAGw/cfJsBESO9Z/HeF7vwlytieew==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ylv2LftNni6SeW8nCpLMD8/wS5xUS6fWtv9U09Vj+BM=;
 b=iCmZuOHI9vkydzRxtCZ7HOJcwHenayoZhMG/haaKu/j0ZR2uyx+o3jqUwgUNZnKXDcYiql66I+v34evbq9QG2VAvBRrjGLV65YPHLRSjSgdFMqFGnhhfjqJdwmPaMeR3slHihxBMj1LKVABqziC11fqthGZjS+CovMk6MNkwCcw=
Received: from PA7P264CA0190.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:376::20)
 by DU0PR08MB9440.eurprd08.prod.outlook.com (2603:10a6:10:42c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 01:47:11 +0000
Received: from MI3PEPF0000855D.eurprd05.prod.outlook.com
 (2603:10a6:102:376:cafe::ad) by PA7P264CA0190.outlook.office365.com
 (2603:10a6:102:376::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 01:47:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000855D.mail.protection.outlook.com (10.167.240.25) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 01:47:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IQ6Y8sftSF9TRV52Qbn9qiOqA0dJ7IEJV3s9hTkX1c73mZpLKPLHMjH+Bd1Aungvb2D0dUlQ3gP/uhrNxILkCHBfinGCzxz0Ger5LUOFuTEKoytixMwqpJNFlae91zLaXgDkmyxFdhWAAr2WPSWmFBouoacfV0yTp34U7/01PNgBUjKfEgZHvkoTqL327UXTHLgEeQhWOzkBQnONrgoi/EwxtDbFegaD7spXnSVvjLGyXEGTXO+wJCOvom0adgoxX8Wz9gY7uS2S4mQiuVApIZgAzmrXvp7hFcJPon18jP2roNCgUxaJD0dVxBU51HP0kxO2EJk6Ed+OZh8hVrBGsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ylv2LftNni6SeW8nCpLMD8/wS5xUS6fWtv9U09Vj+BM=;
 b=dX8oY82EjfHNvkRWOCIn+Is6o0q1qWWFna9nRzSgHVc5bZSupqiC31giJ6HMjGYaKXDKohs2WBYYdR2Pnq8pklZtPaRPALPw+hx60BroDVfaX6I1aru/7IR/W/06dXrixLEeF1fwKU5p5CviYe29ltZpWkH/+P8NpXrVr3EEAi+WHSHCGtd9Kf1SsnO9H1iNF57XAJN6lSFtFbBYlSfhvF8lHBrlsm0zYzZv8/gMsPjj/dnjNGUhX7Xre1w6Q0ZKiy7d7yRKLBquKVzDot/ppLUUZxCMJJu8zzYWyPHeno1B+ACokGTVkpccKIUck0Xbyiqr0F5wBFSB/LWYqP1Tvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ylv2LftNni6SeW8nCpLMD8/wS5xUS6fWtv9U09Vj+BM=;
 b=iCmZuOHI9vkydzRxtCZ7HOJcwHenayoZhMG/haaKu/j0ZR2uyx+o3jqUwgUNZnKXDcYiql66I+v34evbq9QG2VAvBRrjGLV65YPHLRSjSgdFMqFGnhhfjqJdwmPaMeR3slHihxBMj1LKVABqziC11fqthGZjS+CovMk6MNkwCcw=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by DU0PR08MB7661.eurprd08.prod.outlook.com (2603:10a6:10:31b::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Fri, 4 Dec 2026
 01:46:36 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 01:46:35 +0000
From: Justin He <Justin.He@arm.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, Marc Zyngier
	<maz@kernel.org>
Subject: RE: [PATCH v4 3/4] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Topic: [PATCH v4 3/4] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Index: AQHdgxVFVhV1dxjzg0asty0ObsYyR7dLKWYAgADyLdA=
Date: Fri, 4 Dec 2026 01:46:35 +0000
Message-ID:
 <AS2PR08MB9786DCE4869ADC9C8A88AAADF74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261203105805.165749-1-justin.he@arm.com>
 <20261203105805.165749-4-justin.he@arm.com>
 <sashiko-outbox-247660@kernel.org>
In-Reply-To: <sashiko-outbox-247660@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|DU0PR08MB7661:EE_|MI3PEPF0000855D:EE_|DU0PR08MB9440:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d7877df-5d14-406a-fda6-08df51a883a3
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|261021121427099003|261102123227099003|38070700021|56012099006|11063799006|261021123027099003|261028144727099003|261026121527099003|261026140227099003|10067099003|261022105027099003|18002099003|261009223027099003|4143699003|6133799003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 qAXk8q8df23qxix71R7KA2FdFxTUPX+9HsGoGyM2LOxPjADdgcAuur3xj5vudlCZzfLZS7A0DHDZjIkmAe1r73OpzvH9blw2+OE6k8OVwiAx6OTXsTmoQ+iyzemoiSSgsMFOiXPTQQ9nh6FG2syuDQKrSNFIxhZoWAPwGtr+ALmCQe4i3DPBJ9aqzg+vupZchyxIiEvy8WEc7lPOg5chIAKfN5T2Am6SX34YLQrPHJO4ucfLLSx9SiTkDs2wgQcUCORsplBhIChwvflcwgYc7MQl7cehnRXHVrLkKDODWeUFzTemNIshaQFxjSa3Fj6/2ubTQYHlxrMUDaXjnVt/9VFP4JxjTjQTs6UUogELTwzUo/ytsnan6pA2n0MMHL6mb/97evJbaR/nWouf5W97BwKJngkk9i0NFHhYp8I12lS7SlMXlrVSjErnGlcytaQEwuDQv6rVpO87MPmthN8ZtPHCSEoPG+nJqnmOW9/f6b4JPTieaHb/36t+oUDP0Br7OYHs86upeyLmwsVo90BEYXea/nhJb/2luo/sz2Oc7mFZlr+4Ar8Xlv9venWR3ZzqsMhzaD48CUmeD++1a8PGbDyyamGBlTBsvhiTjVp36xMPxmppGMqYSLjET4xPj1ORO0H/Dp3zr61vzanwe1mWDZz6Stmf7xaxNdY6CSPhjU8=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261021121427099003)(261102123227099003)(38070700021)(56012099006)(11063799006)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003)(261022105027099003)(18002099003)(261009223027099003)(4143699003)(6133799003)(22082099003)(3023799007);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
 Xu5EVoe8J95nhO1iOvSsnF+CEGphlXE2u6s/w3S4vTRVK8VhSuch8txkg5r00W5vtKKPrCVYcbYpqGF3oHaYsjMW1+djLS6nktMwijRY+5MSz1CMi8pMv5zpGKkmvgpPQ+JeTkCRx/2iuM2SKbpDAECgNuJT27I49lBsMzimpieudyaY+FSuYkySUJagHY8oxgOjiY77Pgs+JvOFmLDEx2Ko8oAMblJz4T2OKY9pKk/OD+feF6sSYB0QKxcBGr594fFZ3y7bMjai4gCN7F3l+jl6xALWOjhmME76SCqnGpW3kHm2fI2cSTMUaQg2cXKhCf0Ii3BFnmPeLwiZtEkDBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB7661
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b79ddd1f-103b-44af-3e51-08df51a86e74
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|35042699022|14060799003|23010399003|82310400026|261028144727099003|10067099003|56012099006|11063799006|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|22082099003|18002099003|4143699003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	ADkUng0CrO5ggh67sTw8hPHCWfMDMgVAWR2h4kNadVZxsRJlYiLiEgiiH6U2khWqTPD3t8VGLYHEnZNHiILSsgLeZNLJY4yWwvTI9n/iyaVcl4EQfcgJe5MqAqbRlJ9Dj2jNHpsDBmzYsEsmQfE6U6E7DVCXf+4j7iOUmTxdTCRcD41fTNUdVwQLPmdZ+GD+60Xtf5erR5E96r24Ia7TZot5TNoU39FNN6pr0vIjmKyGg6E6zGiXPfNBgTbP+W5RuUUpZvTJLC1z9NklxdK69g7L5KMQE1fr+xWGRwyE7wKqEXmkNnSPoX+3VPEKld3Dhkc4/P6qIOHNOgcYWszHu6xEoKmpMlx/5xjQvFZV/orZUqa9uD4sgUySl3YbirZbnNqZvk+im+9KY+zm/k/f5gpv/+jVIoFiR3K7L2W1T/pnDHxTGWhCbqn+1vyA0GyjHIyi9owia+2SvRtS4nejeGXjeFYejtZSmhVVZa2KM6RKk/pf4MO627486icKDy/2cuUmTmt4Oh8q8H1Xz6ZpzBDhh24UBzzOqNuFt/A1pFco3p61P4FHOQiVxeEfjQ2nNxZ3GhjfhrTj5yOTlhBepXzwfcgzABiiun2QKbdIb+gMIyKJyvzbLtiXLnN4QhSEME229/7Q5g1SSYNGMDQIgg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(35042699022)(14060799003)(23010399003)(82310400026)(261028144727099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(22082099003)(18002099003)(4143699003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	viOvEa0+EyObg1qxWXvTiZpfB/liaC1ewEh/bchjKwBlNnn50z+/xqLpgXe4RoIp7TMhzqR9ZDiKuvq26fSUy7ty6lhWw2XjcAC0WsUx4bmHj8Deu/AkSQ7hHM5vqL7jAqmrcAdesJQvyzuQFdQyZOYNGjqHq29ssI6MCSLlMV3UN4QsqPwqr95wAFff/4JnKissh3jKHDJDRfQJ52UnEKHb7M2h9ifywD9g8JD8WDokH6CJa8Xwk+z+vzhrn09T02vK08AMYEPR8QDhCNhhY2r8BkjPyAGgmJmmL/BthwqLvdgHOOFPtpkeD9I5GP0kFFDY5KmDvVSb8RW5hOQBWF9HEAamCHS8LWLFgCYdG6Er6UfVlITxJdPL9HCwwimZr2SVkGAQqdnTVC5raMeF88nX+DVcjhmTstusFiLRKR0EwVe5gFMNFKDkMS1YkC8W
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 01:47:11.2815
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d7877df-5d14-406a-fda6-08df51a883a3
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000855D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9440

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogVGh1cnNkYXksIERlY2Vt
YmVyIDMsIDIwMjYgNzoxNyBQTQ0KPiBUbzogSnVzdGluIEhlIDxKdXN0aW4uSGVAYXJtLmNvbT4N
Cj4gQ2M6IGt2bWFybUBsaXN0cy5saW51eC5kZXY7IGt2bUB2Z2VyLmtlcm5lbC5vcmc7IE9saXZl
ciBVcHRvbg0KPiA8b3VwdG9uQGtlcm5lbC5vcmc+OyBNYXJjIFp5bmdpZXIgPG1hekBrZXJuZWwu
b3JnPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHY0IDMvNF0gS1ZNOiBhcm02NDogc2VsZnRlc3Rz
OiBBZGQgYSB0ZXN0IGZvciBWTkNSX0VMMg0KPiB0cmFuc2xhdGlvbiBmYXVsdHMNCj4NCj4gVGhh
bmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgNCBw
b3RlbnRpYWwNCj4gaXNzdWVzIHRvIGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIEtWTTogYXJtNjQ6
IHNlbGZ0ZXN0czogbWlzc2luZyB2R0lDdjMgYW5kIE5WPTAgY2hlY2sgdmlhDQo+ICAgdGVzdF9z
dXBwb3J0c19lbDIoKQ0KPiAtIFtMb3ddIEtWTTogYXJtNjQ6IHNlbGZ0ZXN0czogdmNwdV9nZXRf
c3RhdCgpIGluIFRFU1RfQVNTRVJUKCkgY2FuDQo+ICAgY2xvYmJlciBlcnJubw0KPiAtIFtMb3dd
IEtWTTogYXJtNjQ6IHNlbGZ0ZXN0czogbnZfdm5jcl9hYm9ydCBvbWl0cyBrc2VsZnRlc3QgVEFQ
DQo+ICAgcmVwb3J0aW5nIHdyYXBwZXJzDQo+IC0gW0xvd10gS1ZNOiBhcm02NDogc2VsZnRlc3Rz
OiBlbXB0eSBzaWdhbHJtX2hhbmRsZXIoKSBtaXNoYW5kbGVzIEVJTlRSDQo+ICAgYW5kIHRpbWVv
dXQNCj4gLS0NCg0KQWxsIGZvdXIgcG9pbnRzIG1ha2Ugc2Vuc2UgdG8gbWUuIEkgd2lsbCBhZGRy
ZXNzIHRoZW0NCmluIHY1IGJ5IHN3aXRjaGluZyB0byB0ZXN0X3N1cHBvcnRzX2VsMigpLCBzYXZp
bmcgZXJybm8gYmVmb3JlIHJlYWRpbmcNCnZjcHVfZ2V0X3N0YXQoKSwgdHJhY2tpbmcgU0lHQUxS
TSB3aXRoIGEgZmxhZyBhbmQgc2V0aXRpbWVyKCkgd2hpbGUNCnJldHJ5aW5nIG9uIHVucmVsYXRl
ZCBFSU5UUiwgYW5kIHJlcG9ydGluZyByZXN1bHRzIHdpdGggdGhlIGtzZWxmdGVzdA0KVEFQIGhl
bHBlcnMuDQoNCl9fXw0KQmVzdCBSZWdhcmRzLA0KSmlhIEhlIChKdXN0aW4pDQoNCj4NCj4gY29t
bWl0IDQxNzYzNmFhMjY4NTk4YjlmNTUwODhlNjg5OTE5N2Q2ZWZmYTNlNjcNCj4gQXV0aG9yOiBK
aWEgSGUgPGp1c3Rpbi5oZUBhcm0uY29tPg0KPg0KPiBLVk06IGFybTY0OiBzZWxmdGVzdHM6IEFk
ZCBhIHRlc3QgZm9yIFZOQ1JfRUwyIHRyYW5zbGF0aW9uIGZhdWx0cw0KPg0KPiBUaGlzIGNvbW1p
dCBhZGRzIGFuIGFybTY0IEtWTSBzZWxmdGVzdCB0aGF0IGVudGVycyBhIG5lc3RlZCBFTDIgY29u
dGV4dA0KPiB3aXRoIEhDUl9FTDIue05WLE5WMn0gYW5kIFRDUl9FTDIuSEEgc2V0LCByZWFkcyBW
VFRCUl9FTDIgdGhyb3VnaCB0aGUNCj4gVk5DUg0KPiBwYWdlLCBhbmQgdmVyaWZpZXMgS1ZNJ3Mg
aGFuZGxpbmcgb2Ygd3JpdGFibGUgYW5kIHJlYWQtb25seSB0cmFuc2xhdGlvbg0KPiB0YWJsZXMg
d2l0aCB0aGUgYWNjZXNzIGZsYWcgc2V0IG9yIGNsZWFyLg0KPg0KPiA+IGRpZmYgLS1naXQgYS90
b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9rdm0vYXJtNjQvbnZfdm5jcl9hYm9ydC5jDQo+IGIvdG9v
bHMvdGVzdGluZy9zZWxmdGVzdHMva3ZtL2FybTY0L252X3ZuY3JfYWJvcnQuYw0KPiA+IG5ldyBm
aWxlIG1vZGUgMTAwNjQ0DQo+ID4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMDI3OWE5OTkwZDI4YQ0K
PiA+IC0tLSAvZGV2L251bGwNCj4gPiArKysgYi90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9rdm0v
YXJtNjQvbnZfdm5jcl9hYm9ydC5jDQo+DQo+IFsgLi4uIF0NCj4NCj4gPiArc3RhdGljIHZvaWQg
c2lnYWxybV9oYW5kbGVyKGludCBzaWcpDQo+ID4gK3sNCj4gPiArfQ0KPg0KPiBbIC4uLiBdDQo+
DQo+ID4gKyAgIGFsYXJtKFRJTUVPVVRfU0VDKTsNCj4gPiArICAgcmV0ID0gX192Y3B1X3J1bih2
Y3B1KTsNCj4gPiArICAgYWxhcm0oMCk7DQo+DQo+IFtTZXZlcml0eTogTG93XQ0KPiBDYW4gYW4g
dW5yZWxhdGVkIHNpZ25hbCBjYXVzZSBhIGZhbHNlIHRpbWVvdXQgaGVyZSwgb3IgY2FuIGEgbG9z
dCBTSUdBTFJNDQo+IGxlYXZlIF9fdmNwdV9ydW4oKSBodW5nIGluZGVmaW5pdGVseT8NCj4NCj4g
c2lnYWxybV9oYW5kbGVyKCkgZG9lcyBub3QgcmVjb3JkIFNJR0FMUk0gZGVsaXZlcnksIGFuZCBf
X3ZjcHVfcnVuKCkgaXMgbm90DQo+IHJldHJpZWQgb24gRUlOVFIsIHNvIGFueSB1bnJlbGF0ZWQg
c2lnbmFsIHRyaWdnZXJzIGEgZmFsc2UgdGltZW91dCBmYWlsdXJlLg0KPiBDb252ZXJzZWx5LCBp
ZiB0aGUgb25lLXNob3QgYWxhcm0gZmlyZXMgYmVmb3JlIEtWTV9SVU4gZW50cnksIHRoZSBlbXB0
eQ0KPiBoYW5kbGVyIGNvbnN1bWVzIGl0IGFuZCBfX3ZjcHVfcnVuKCkgY2FuIGJsb2NrIHdpdGgg
bm8gdGltZXIgYXJtZWQuDQo+DQo+IFJlY29yZGluZyBTSUdBTFJNIGluIGEgdm9sYXRpbGUgc2ln
X2F0b21pY190IGZsYWcsIHJldHJ5aW5nIF9fdmNwdV9ydW4oKQ0KPiB3aGlsZSB0aGF0IGZsYWcg
aXMgY2xlYXIsIGFuZCBjaGVja2luZyBpdCBhcm91bmQgZW50cnkgKG9yIHVzaW5nIGEgcGVyaW9k
aWMNCj4gSVRJTUVSX1JFQUwpIHdvdWxkIGhhbmRsZSBib3RoIGNhc2VzLg0KPg0KPiA+ICsgICBU
RVNUX0FTU0VSVCghcmV0IHx8IGVycm5vICE9IEVJTlRSLA0KPiA+ICsgICAgICAgICAgICAgICAi
JXM6IHZDUFUgbWFkZSBubyBwcm9ncmVzcyBpbiAlZHMgKCVsdSBleGl0cykiLA0KPiA+ICsgICAg
ICAgICAgICAgICBtb2RlX25hbWVbbW9kZV0sIFRJTUVPVVRfU0VDLCB2Y3B1X2dldF9zdGF0KHZj
cHUsDQo+IGV4aXRzKSk7DQo+ID4gKyAgIFRFU1RfQVNTRVJUKCFyZXQsIEtWTV9JT0NUTF9FUlJP
UihLVk1fUlVOLCByZXQpKTsNCj4NCj4gW1NldmVyaXR5OiBMb3ddDQo+IENvdWxkIHZjcHVfZ2V0
X3N0YXQodmNwdSwgZXhpdHMpIGNsb2JiZXIgZXJybm8gYmVmb3JlIGl0IGlzIGNoZWNrZWQgaGVy
ZT8NCj4NCj4gVEVTVF9BU1NFUlQoKSBleHBhbmRzIHRvIGEgZnVuY3Rpb24gY2FsbCwgc28gdmNw
dV9nZXRfc3RhdCgpIHJ1bnMgb24gZXZlcnkNCj4gY2FsbCBpbiB1bnNwZWNpZmllZCBvcmRlciBy
ZWxhdGl2ZSB0byBlcnJubyAhPSBFSU5UUiwgYW5kIGJlZm9yZSB0aGUgbmV4dA0KPiBURVNUX0FT
U0VSVCgpIHJlYWRzIGVycm5vLiAgT24gZmlyc3QgdXNlLCBrdm1fZ2V0X3N0YXQoKSBjYWxscyBj
YWxsb2MoKSBhbmQNCj4gcHJlYWQoKSwgd2hpY2ggbWF5IG92ZXJ3cml0ZSBlcnJubyBhbmQgY29y
cnVwdCB0aGUgZmFpbHVyZSBkaWFnbm9zdGljLg0KPg0KPiBTYXZpbmcgZXJybm8gaW1tZWRpYXRl
bHkgYWZ0ZXIgX192Y3B1X3J1bigpIGFuZCBvbmx5IGNhbGxpbmcgdmNwdV9nZXRfc3RhdCgpDQo+
IGluIHRoZSB0aW1lb3V0IGZhaWx1cmUgYnJhbmNoIGF2b2lkcyB0aGlzIGFuZCBza2lwcyB0aGUg
c3RhdHMgbG9va3VwIG9uDQo+IHBhc3NpbmcgcnVucy4NCj4NCj4gWyAuLi4gXQ0KPg0KPiA+ICsg
ICBURVNUX1JFUVVJUkUoa3ZtX2NoZWNrX2NhcChLVk1fQ0FQX0FSTV9FTDIpKTsNCj4NCj4gW1Nl
dmVyaXR5OiBNZWRpdW1dDQo+IFNob3VsZCB0aGlzIHVzZSB0ZXN0X3N1cHBvcnRzX2VsMigpIGlu
c3RlYWQgb2YgY2hlY2tpbmcgS1ZNX0NBUF9BUk1fRUwyDQo+IGRpcmVjdGx5Pw0KPg0KPiBLVk1f
Q0FQX0FSTV9FTDIgZG9lcyBub3QgY2hlY2sgZm9yIHZHSUN2MyBzdXBwb3J0LCBzbyBvbiBob3N0
cyB3aXRob3V0DQo+IHZHSUN2MyBrdm1fYXJjaF92bV9wb3N0X2NyZWF0ZSgpIGxlYXZlcyB2bS0+
YXJjaC5oYXNfZ2ljIGZhbHNlIGFuZCB0aGUgZmlyc3QNCj4gS1ZNX1JVTiBmYWlscyB3aXRoIC1F
QUdBSU4gaW4ga3ZtX3ZjcHVfZmlyc3RfcnVuX2luaXQoKSAtPg0KPiBrdm1fdmdpY192Y3B1X252
X2luaXQoKSAtPiBrdm1fdmdpY19zZXRfb3duZXIoKSBpbnN0ZWFkIG9mIHNraXBwaW5nLg0KPg0K
PiBVc2luZyB0ZXN0X3N1cHBvcnRzX2VsMigpIGFsc28gcmVzcGVjdHMgdGhlIE5WPTAgZW52aXJv
bm1lbnQgb3ZlcnJpZGUgdXNlZA0KPiBieSBvdGhlciBhcm02NCBuZXN0ZWQgdmlydHVhbGl6YXRp
b24gc2VsZnRlc3RzLg0KPg0KPiA+ICsgICBURVNUX0FTU0VSVCghc2lnYWN0aW9uKFNJR0FMUk0s
ICZzYSwgTlVMTCksICJzaWdhY3Rpb24gZmFpbGVkIik7DQo+ID4gKw0KPiA+ICsgICBydW5fdGVz
dChSV19QVF9BRl9DTEVBUik7DQo+ID4gKyAgIHJ1bl90ZXN0KFJPX1BUX0FGX1NFVCk7DQo+ID4g
KyAgIHJ1bl90ZXN0KFJPX1BUX0FGX0NMRUFSKTsNCj4gPiArDQo+ID4gKyAgIHJldHVybiAwOw0K
PiA+ICt9DQo+DQo+IFtTZXZlcml0eTogTG93XQ0KPiBUaGlzIGlzbid0IGEgYnVnLCBidXQgdGhl
IHRlc3QgcHJpbnRzIHBhc3MgbGluZXMgd2l0aCBwcl9pbmZvKCkgaW4NCj4gcnVuX3Rlc3QoKSBh
bmQgcmV0dXJucyAwIGRpcmVjdGx5IGZyb20gbWFpbigpIGluc3RlYWQgb2YgdXNpbmcgdGhlIGtz
ZWxmdGVzdA0KPiBUQVAgd3JhcHBlcnMuDQo+DQo+IENoZWNraW5nIHByZXJlcXVpc2l0ZXMgYmVm
b3JlIGNhbGxpbmcga3NmdF9wcmludF9oZWFkZXIoKSBhbmQNCj4ga3NmdF9zZXRfcGxhbigpLCB0
aGVuIHJlcG9ydGluZyBlYWNoIGNhc2Ugd2l0aCBrc2Z0X3Rlc3RfcmVzdWx0X3Bhc3MoKSBhbmQN
Cj4gZW5kaW5nIHdpdGgga3NmdF9maW5pc2hlZCgpLCB3b3VsZCBtYXRjaCBrc2VsZnRlc3QgY29u
dmVudGlvbnMgYW5kIHNpYmxpbmcNCj4gYXJtNjQgS1ZNIHNlbGZ0ZXN0cy4NCj4NCj4gLS0NCj4g
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYx
MjAzMTA1ODA1LjE2NTc0OS0xLQ0KPiBqdXN0aW4uaGVAYXJtLmNvbT9wYXJ0PTMNCklNUE9SVEFO
VCBOT1RJQ0U6IFRoZSBjb250ZW50cyBvZiB0aGlzIGVtYWlsIGFuZCBhbnkgYXR0YWNobWVudHMg
YXJlIGNvbmZpZGVudGlhbCBhbmQgbWF5IGFsc28gYmUgcHJpdmlsZWdlZC4gSWYgeW91IGFyZSBu
b3QgdGhlIGludGVuZGVkIHJlY2lwaWVudCwgcGxlYXNlIG5vdGlmeSB0aGUgc2VuZGVyIGltbWVk
aWF0ZWx5IGFuZCBkbyBub3QgZGlzY2xvc2UgdGhlIGNvbnRlbnRzIHRvIGFueSBvdGhlciBwZXJz
b24sIHVzZSBpdCBmb3IgYW55IHB1cnBvc2UsIG9yIHN0b3JlIG9yIGNvcHkgdGhlIGluZm9ybWF0
aW9uIGluIGFueSBtZWRpdW0uIFRoYW5rIHlvdS4NCg==
