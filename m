Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.53
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796471374;
	b=b0gzdLY1bFILmAxoIcBeJCc3HSP4fiLZpiYRhrOsDRUptu3S7u4UaFAqUVqPkfzy/1xO
	 B1oobtzjoue17hLXDxzcsxWjAGv5iVkrkkjs4ENdniF0IHvhA8FcO5qKMSHBXwhfOVC2x
	 BVQLwRpZqai7ulYtkZZ8r1qWw6xpql6CTREMH1OtgT0uiug0Aq8mP0vX6wLvAnhPsonqD
	 4tQBD7FGUlCxJEsJLaW+OXt8j7BvHKPOQhX7UYxzDHimEpxN60urhhutJ3JtjPIybUUlC
	 /XoZ7raluU3qJiMUYm3fStgTcWxn/VEMBXupkGjmmqqCKytwDxJbBMjMEVGu/O/ITvA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471374;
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
	bh=cvL/fnmQPN39Zd3pgtvcQq2krvWVfkUj7HtCGdnJwEg=;
	b=OExoj1O8v4KPEMFX7WEEMtO4+xH7i7pHQLIlw0BeHWUfTNik0KutNZcvq0zFjHRvhjpN
	 ZZmzUuIZa/wQyIcVEuwTACyfQ9/6EqXegMUmWuoPViBiNO4S1rSRTWWxotsgOqEi95mRU
	 s0JpIKYf+CGF4letqkvNsrEsqiJxCSq0tp8/FkSUr+RnT/d2+rh0gazClCtm8FlLWo5H3
	 Io+8jfxjbFR+X6enPgQhO69Ro36OAZZnfTNLKwLyLcijFd6mA8cbsrPV47cdLEHyrCnoa
	 lCk5SSQWGF5qLLimCNVvi34CAATXARf/7ulD/RkOGvTyQ6QpHQiNyI/Ns6mJWJ03+Rw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Vn3drae5;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Vn3drae5;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.53
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013053.outbound.protection.outlook.com [40.107.162.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480EB606A322;
	Sat,  5 Dec 2026 11:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Vn3drae5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Vn3drae5
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=PE+EmT/aqzzahz6RfxCFHiZ2TzeKv3J6Ud9xadpNGXBBP4hOKMitKNuTA/JGMg1Z4TZfg4YK4alrWoZqDZCEFOAOzyB0s+w6sDI1lNfB4UGnCqN9N/jD7yZKP6//9YZ23gIM/3uZXfCAXTg8Tv1Gzc2s3Dvu0qmfey43pBwn7MEdMPt0Fo98qRVHzjlzihOzfXWl31UR2cB9jDTopoPjj8Wi9GAZsMpCXoqOsRrk0fvmdjV8AEP/axvykVgbOXJYw9DjoQRia6Q2evkLjekvcGgcHZ03s8suwMgwl3upcDdPX5HxbkwofOH+9jY9jzXqQmLFUhiu073TxzCzD9j5ow==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cvL/fnmQPN39Zd3pgtvcQq2krvWVfkUj7HtCGdnJwEg=;
 b=hSJ8jRNlg5wJROSNDCMh+fA+RxhAETz8mfrlC/niLI3cPPF2voeyx/x6v9zHrKwdYFpylHWKXgpmKYRdsCZHYvbYJPUxOUlNiCSgRimY5Ymqc3z/6lJ1VMuYsGNHQhFQKN5wi/M+kCgNHhNFoYAT8vq6PLzHixtj4w6TvAYn6f2zsf2fT9azIX+gW05MaRoRh5I9E3aPar83sZ4UyJc7VAujF4BbfNYtXsNZ4iT8FAlWm6QkPWBzSB7y8NxHT4aJbK1YcQO7FsHdCj0/GjkEMbhTP8gr+o62ayjRa90yFDR1/CPxgjhbo3kN888S89xc1Y5KEvrcEpF6sX+CPxInDQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cvL/fnmQPN39Zd3pgtvcQq2krvWVfkUj7HtCGdnJwEg=;
 b=Vn3drae5KWY7UxdqXvTqvrLc9yavKWC0LvANcsnonV2TmMbRY1dt6xQAljYNlBzemd3Loq9clLGqH7CdijhQpLjnaRWSDGosId8MOCaMgrys5sydy4iv0oO7GTkBiAgkoA4qAhszWCrEWvMaNagiYd5ujAMlVV35rHReVfQG4q4=
Received: from DU2PR04CA0074.eurprd04.prod.outlook.com (2603:10a6:10:232::19)
 by DBBPR08MB10627.eurprd08.prod.outlook.com (2603:10a6:10:52e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 11:49:27 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:232:cafe::2c) by DU2PR04CA0074.outlook.office365.com
 (2603:10a6:10:232::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 11:49:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Sat, 5 Dec 2026 11:49:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yxPgHT6dfO+yVj+Z0uwjur407aZyY5j9gbpRpBETemgOie9aY/Y3HlT/9siLdZdxCTrH9cA5iNXv25ctNd39SFGS/nuLDfktBtnowK3LtjAVnh4OTSHUJ9n7Av7UtBKuev1srmI0IDeGqqzxICyhPimViHCAyfEqq4ekRMBWho+2j/KUgQrJpCWQPzoqgjHH+NtnotyjLfCzcBG7hfxzie+uYmJABb+9hH4xsDxqWaxGgTWpjRGJUDwx6/8gH6+2zqVmoQ0uoLkzY+Qk0yBuceTQFbg0Q8dSMFSmXwqhHT69TQSJ1GuG/SMNR8fAU5j+aXDGy9C5BhkKL3d50JFzFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cvL/fnmQPN39Zd3pgtvcQq2krvWVfkUj7HtCGdnJwEg=;
 b=tV5YDqnJ9ozD9fbeL+FE+dJeoqFUSwSQ8rNR6cSyaizzH0NGDG+Lj2pijUgqB/aFGoB2vgxNQFTP/LA18wZgaqSAsSqrRh59q7cwq1137e+HxgJoPYo94eth+tPn2BRHf/DlPABkB19CkDY2MY0/Rj+l0srhGr0PvUF8QmYM1bfCvkx0veLxVn8XiywcQIxd3qbCSQYIsAwK8OQkWWhaceXVNQXKI69nX5Nj14Ft3TQFFqEMGmH7aPUBEvopyREtxb/IlEDhRsHa8iyZjJTojgGqR41WxiX7FrNY/0DQtGbgFAVl0gw4DwKN5Xa23qtHDnGrPG2LNK44NX3+Bb4nIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cvL/fnmQPN39Zd3pgtvcQq2krvWVfkUj7HtCGdnJwEg=;
 b=Vn3drae5KWY7UxdqXvTqvrLc9yavKWC0LvANcsnonV2TmMbRY1dt6xQAljYNlBzemd3Loq9clLGqH7CdijhQpLjnaRWSDGosId8MOCaMgrys5sydy4iv0oO7GTkBiAgkoA4qAhszWCrEWvMaNagiYd5ujAMlVV35rHReVfQG4q4=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AS8PR08MB9573.eurprd08.prod.outlook.com (2603:10a6:20b:61b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 11:48:53 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 11:48:53 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>
Subject: RE: [PATCH v5 3/3] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Topic: [PATCH v5 3/3] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Index: AQHdhKTmO24eJcqOrU+5egRELnAxDrdORI0AgAAInuCAAAROgIAAAe7g
Date: Sat, 5 Dec 2026 11:48:53 +0000
Message-ID:
 <AS2PR08MB9786E988C0395EB4EB3E97E6F7492@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261205103844.3405166-1-justin.he@arm.com>
	<20261205103844.3405166-4-justin.he@arm.com>
	<sashiko-outbox-251419@kernel.org>
	<AS2PR08MB9786BF8E6C17D8B91DC2F4B5F7492@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86pkvgvtuu.wl-maz@kernel.org>
In-Reply-To: <86pkvgvtuu.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|AS8PR08MB9573:EE_|DU2PEPF00028D03:EE_|DBBPR08MB10627:EE_
X-MS-Office365-Filtering-Correlation-Id: 8157b463-4e69-44fc-424e-08df52c5d0b1
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 QAUL1eShJ5oCQj9WJvJNvhX6iVT0UQyoZUDf5tNPbM+tCYZsF1S5LZvqlY8etYSDKQze/O53qxOTJU/Yb8QIXAq3PpusmcN9Fyy7TQroEwNjx+a7gBjGzdH2Pu9sFVmqofWiQueEnGmL1pMpTCyzxtjVotp+HEah/gSByYE4M/o+TrtHlrgtLrp1/Yg5DrGpbIs0rgSun2uJvIBSYsulbVdDW2r8ZaLklFB+KSA3xWc+juMeqzHdeVAXKDaE78Ynp2+CaXL/m8rFVxUj0ToKfl+s7QsZgB9Iz9cekdFi12VomRKuj3KxJbFfyYCZwTO1qso8+U82WDUSpEdyXf4/+UivD8Be9Ea/7dlLORu54XzOjs4coA9FaTKmLGQ011IurJJ08JQOixkVTSJh/eOryQ+9LDfPoURvjkP6lihrwFuXHwJ6FG/Zo/QBv+LlO98udq6+5ubS1M4o2J+vdRZHEZ76HKKYc0lB77+AI0OAykLTdLGZTf4xXJwAcDfV6vBBRiVDY41XnOH2PmKEi1IMI6kZs4onx+HNXsE9FCpgmYfWqs6SrJ35PV6PZF7zpFFIu/8r23mEmXL7vWsUtYP6dld5X0Ubi+crOwXZ9CvZ7mB13AqK0oisuJG9LhzxqsQdhIjFUfw1TdxKdTLFB3/foRg50lDAUNgSXy0dIZl3eV4lz2kY+PF9VG756KDQIhLFBYMO44PmvrOt98Ruv27T/VKb0RWvS3ZaXKISmgnAKdk=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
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
 DFLd4H/QjZTMvso1YDfKVZDYODXvxlrewwrXj13wfyHRo7+QEu2Vxq5JK3Z5J2gFTGRPUs3nRc/WdN2+6pvY/A6IFxDpiBIt4KPSMYh3Jqbk0Zxw8MVp/I6m8cNGahQnu8q7E1Y15ZturQeWd1r748cstiTwHCASBtFTsvqt8bTwInjO49Z0/OWlDBO+YxODqu6+iMmq7NTyANtH86KYDZGsO2wU4JaixcV1ziDl6G8Lj77WffdXIQS9fVRKpUe2uaXJge/x+L+Dw58zWzcH4Wg4qCojPy3lZRTAdS9BWUsSf7AWNskhZcGku/abGXzEFTuoj58cPPiQrVOSpJUo3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9573
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	98d5b0a0-a01b-474e-1ce3-08df52c5bc91
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|14060799003|376014|35042699022|36860700016|23010399003|4143699003|11063799006|18002099003|22082099003|6133799003|261028144727099003|261026140227099003|56012099006|10067099003|261009223027099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	agZUdFGJCHZV03um0ozChPIf1xywreg/7WSoXJPGPjk4TstG1AojRDKX3PyQ3fkafd2pGYUgsVCWyWdM4vvUyhe4LXoIyi/PSwjc0747OWloW2eLbYgazzgA/+KvFbQ3+m3sr/s4lhJFY6/DUEwQFgSVu8y/uh24kFXA9IOZ5JnYRw+m0iV8rKmXzSruA+3VKTuX+SRvd3iSvakXX+ObwT0cX40sHgB1e/9KqrrzFwVytnDxRdcBrHo3yLFkfkhQmlL3Z7C8WKVPz/lyTlfNATrUjkpCC/bOi+ksXejFoovV8gS/BMawBAyWJljaO1PAIFHh136W5ahWFOrWmY8jUUgMA/hi8gIhwTHcL2xDvmlUupYJPO9T0IJQLHvmINVPnaqRWwuosQRaaLR5iXVhUtMzjxXvHwMTksFTPoFEOcufudM9rk14ilLyywLrCUdfT9jw2PtnMpufLU3nkhLuRTTB8z5rQn0DY+IZZFFYkJRrTZWLyOAriO9HvTxOSM8q2pMLCI/DTg3Wqco/kfsw8VM4xONnX/ZBiPAbbd9vSFnWFgmNl0JsMwbb9GRE6tieeNx6UMXQ98ZMgjOnzvPIP258eL+hzfEUou6RcPW+WKUynx45J3auBKZrMvbE/SxCaopn8pEeEBnck6coYWxSxAXNap4hlTE62rT+hwelCnLHV7AevBNY+A63dIbcwI7SWwMv73IVrvwx8nYUgktkqA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(14060799003)(376014)(35042699022)(36860700016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(6133799003)(261028144727099003)(261026140227099003)(56012099006)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	S3QY+9lG5HTirChHi+X7Nog9MfYkvLf/cfIOuF7X+EHvj0cQzUqLwicYUs8WRyRHKsLoWQnzfAm6i28EIXYDrV8IRZ/gwfA2dTOoIjYfzg6HVK/mMeaL+oxaVo0axP1Fu0hiNPXwXdseUalE0p3f1u7Nbzact5qN+weKulmzmMQhCQNr37BSGDGG83oob3D1BlPPQxUme/pXg+0ttKr456PNVaD/1Ld5CjGALXk1Xh+SxMhdwb41HVIZkT8EuAPwMP6Y+5fvuiVToJE+vOKk0wTvCCTKGvEpsSD3zuVWjZIwlWrYEol1FDc9inq/+ayvT4oQz38f9R/Zk6tipo90hV8iP0UMD5nbnvUZsiEtA3fPEEgkOJooWM1b6PVPaz1k/M7ZygxLCoBB0Igb17+qBZcYk151XPKP2PsewxDbhoPSIb7Y7uwJabFA7Y2JvsDS
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 11:49:27.2224
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8157b463-4e69-44fc-424e-08df52c5d0b1
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB10627



> -----Original Message-----
[...]
> > > Subject: Re: [PATCH v5 3/3] KVM: arm64: selftests: Add a test for VNC=
R_EL2
> > > translation faults
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Low] KVM: selftests: unconditional timed_out check races with SIGA=
LRM
> > >   in run_test()
> >
> > I confirmed this race while reviewing the code. A late SIGALRM could ca=
use
> > a successful KVM_RUN to be reported as timed out or mask another ioctl
> > error. I'll test this and gate the timeout check on
> > ret && err =3D=3D EINTR && timed_out.
> >
> > Sorry for the churn. Looks like I'll need a v6.
>=20
> Just post the diff against v5. That's enough emails! ;-)
>=20
Hi Marc,

Sure, here is the diff against v5 (tested on Neoverse-N2 with 4K host
pages: 3/3 TAP pass, clean SKIP under NV=3D0, and timeout on an unpatched
kernel):

diff --git a/tools/testing/selftests/kvm/arm64/nv_vncr_abort.c b/tools/test=
ing/selftests/kvm/arm64/nv_vncr_abort.c
index 017bc63cf99c..721528efa538 100644
--- a/tools/testing/selftests/kvm/arm64/nv_vncr_abort.c
+++ b/tools/testing/selftests/kvm/arm64/nv_vncr_abort.c
@@ -221,7 +221,7 @@ static void run_test(enum test_mode mode)
     TEST_ASSERT(!setitimer(ITIMER_REAL, &disarm, NULL),
             "setitimer disarm failed");
=20
-	if (timed_out)
+	if (ret && err =3D=3D EINTR && timed_out)
         TEST_FAIL("%s: vCPU made no progress in %ds (%lu exits)",
               mode_name[mode], TIMEOUT_SEC,
               vcpu_get_stat(vcpu, exits));

Thanks,
Justin (Jia He)
