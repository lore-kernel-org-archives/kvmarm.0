Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.39
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797066132;
	b=ao5sR3RDwmu1t17H74zNEthL+30zsw/956rB+NnIOSxS4lz4VVNBqoRpIFJV1v5c/u/L
	 izXy8hc/L/EmyBW1srpIDmShGn8BaVhCSPcMiavoRoUdiq1w+YXEH8uYdUdqY3D1X1LaB
	 amABeK8BGEX7tZz4u4SKDpTRFr6xLm7l+/tpUjanX1bzJuRGsqmCHj6+I+G+WBreMEnnF
	 Vkhc5hSQ0Z1rY3l7/zHoNEMqFmr3BVV0/2DPLUgbbxvwz8LiqrZWNMRWt8IclRJuFEQwe
	 Uq7++qmZVv5lwjTAOyMmMfR/Akrcd/X+0+B7GGzmFumhPMrvxyV76RE2pBASAGXMJAw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066132;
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
	bh=wuBYIz786tX7bKyd5aT4JMmPPv1jd7by17VlJPd5TxE=;
	b=oduqil5A1OeHHswJXQ1FM+BYolgn0bugKFIGQrdSzE99ggvB0127KCVxQCdD5S1PB8Ty
	 RRI2dqOkoDnMkFppRWzfGEhtrrbPKouhYcC1NZcKV6MUutW5oH+pZESSwfCRjHJeiV4e4
	 LKDSpF4lmdDMnV5TjOfcAMHrxU6YPTrXRt0AKO3Fj90rbz4vjU73F43pYVygdH+46IHsy
	 EgId5C7m90iT6epKVJ7SgROgoFaAA0iTCjxGe6Apz6kKhslTT+c+ez0sFQKhKfdzK/XO9
	 xm77hY6009o1zMQueHIcKPaKzsTSJXdObXK6npx14eGGQzGvmYU6xvsei8HKiWqxQSw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WGq7URYf;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WGq7URYf;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.39
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011039.outbound.protection.outlook.com [52.101.65.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE15606A31D;
	Sat, 12 Dec 2026 09:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WGq7URYf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WGq7URYf
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=eH0e3J1XOdJB0DRPS/dWc8EooxBT48SVD443T6VYdZKwZWxovsa7bz+HuaP0Ohe4843UG5iAvBJTma9P2HXSR0Lx+4eN91AHcuJhUENC/Ao0zLG6PDE58+xTqnhWjS3ohDUz2opG/VQYo2IRCa8P0mrM89xJCcI1vso0sAC5DqP7tbxdavYb5OKNm0AXhDhEeA2Ie5cdjMAx5uy5D5QHj9WLikJIlz9x0Aiwxx4gvkPZV9TAElC2JLUUqlBB8vfaJwpQBdJs1YuNGBUgv4Dlcbfen+SQ2kGbRuYsZZMkWq9jYYY32ex+GZd2DTHMlKKsGBkuRy1lPd9gBngNs1S8Ig==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wuBYIz786tX7bKyd5aT4JMmPPv1jd7by17VlJPd5TxE=;
 b=lSqb80RXYmFTAltarXYg4ZKJhBS8tp/wbNFPCId/kHJCbiUT0HuNT5FpcvpXbVnmGZemq2YeL5vXeBaHLu6LGAqUunFAVUp67wyCt8FsSWFraSaboN3XC5DDTVeI+jzIwQ/gvk+I0h53YFJAbatVQiToaTOtIcspRDITzUUE6/s7zVBAbTyt56vBIEOEXHdQlRffB0ng0i8g0AF4P9z0rfQz92avjr3u1wKmnA0nK54njCwPegpAldvbED6pvZyR3UWWvwC2rI0fN+dQwVx/Pg18aCZepmV4VS/K7qwdWHRXHdcTcd6qdfWQAHfdRPf/KK0M2TaTWohNx8G1oXTqKQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wuBYIz786tX7bKyd5aT4JMmPPv1jd7by17VlJPd5TxE=;
 b=WGq7URYf+XmcdoNGPPEBTV4nhbg9RnrpK6hjU+n18QWnufqCjf1u8R+fHZQ/PtpGxzSoznTGVoAHAB7TIGQlo64N3254HQqwHQ7jQdNAQWCMweMgUdduJcISosc7uLiUzumwZ+6RLRnM42/4LPDlBu8ZGqXaFoinYtpyp5/+KiQ=
Received: from PA7P264CA0080.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:349::10)
 by AS4PR08MB7501.eurprd08.prod.outlook.com (2603:10a6:20b:4e5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 09:02:04 +0000
Received: from ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
 (2603:10a6:102:349:cafe::5d) by PA7P264CA0080.outlook.office365.com
 (2603:10a6:102:349::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 12 Dec 2026 09:02:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6AD.mail.protection.outlook.com (10.167.241.84) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Sat, 12 Dec 2026 09:02:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VZP/rYsvsxhPfzdwFIMJhcMSHzlvJYRrbmNbGwKgt5ctiqRukVsCDLP3JHTIpbfeCHFff0mGJFkobRocEsUMgsaJfoxum86VrKtqIl4VaeGBQ4wpHe5BymC6hMygRE1mlF7Cbr2lorUxcmEEVl5OqIhOMK5FgBN3u5SRXFDPy/210G8famb+CXXIA2VR5FzwsaWQABlbrLr4CdlsmiUjDvhsV+iuNJVW2rVaoAjDfwV8uv+BBlc4ElFhqk3QRPBxFy9Am6+c+f5KOdCHunCUJi6dS0B7UZ3R/sHxwIHIubxRoVKytbXPxyPA327/QW/gA0UmS7a0AsaYOdYww4z4pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wuBYIz786tX7bKyd5aT4JMmPPv1jd7by17VlJPd5TxE=;
 b=ty1tjmJGXYC2RLpSSZMOZmo5j7cKNUfSgMaPGSY8zjbUAF053R4o2/uWAl2oXYuDxICnVLgt8ibHPt9pYQ2+FSONDfxSl568rJ9vYIH5IbXu5sCM+7dOELU1RJZGkykSZBAUa4RWtSHxRJdkFUnR5cEY7I9sRCOL2Pxt0ZAmsEZdeQTLpHZbo9zj699dT2FzZKBnZCbizgCgWcZpseW0kwTDiEIN39zrd7D0gJZZ2vG2AqKhDv2OBO6Bxs0fcQkTX/OB7mA4Jt17pMtjfCFxwPROukRQvMrUgJU7kUe1qb8CSPnBtjXvfkcPurhC4cnZ4tDzOTINVW0RtyRYXDKieQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wuBYIz786tX7bKyd5aT4JMmPPv1jd7by17VlJPd5TxE=;
 b=WGq7URYf+XmcdoNGPPEBTV4nhbg9RnrpK6hjU+n18QWnufqCjf1u8R+fHZQ/PtpGxzSoznTGVoAHAB7TIGQlo64N3254HQqwHQ7jQdNAQWCMweMgUdduJcISosc7uLiUzumwZ+6RLRnM42/4LPDlBu8ZGqXaFoinYtpyp5/+KiQ=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by VI0PR08MB10845.eurprd08.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 09:01:23 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 09:01:23 +0000
From: Justin He <Justin.He@arm.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"linux-rt-devel@lists.linux.dev" <linux-rt-devel@lists.linux.dev>, Oliver
 Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2 2/2] KVM: arm64: gic-v5: Don't make the vPE resident
 while in WFI
Thread-Topic: [PATCH v2 2/2] KVM: arm64: gic-v5: Don't make the vPE resident
 while in WFI
Thread-Index: AQHdidHLt0ael06W/UO81BimA8shBLdYk06AgACG9YA=
Date: Sat, 12 Dec 2026 09:01:23 +0000
Message-ID:
 <AS2PR08MB978645430EE227E9F524389CF7522@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261212004250.1405546-1-justin.he@arm.com>
 <20261212004250.1405546-3-justin.he@arm.com>
 <sashiko-outbox-264828@kernel.org>
In-Reply-To: <sashiko-outbox-264828@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|VI0PR08MB10845:EE_|ZR1PEPF0000E6AD:EE_|AS4PR08MB7501:EE_
client-request-id: 3957d565-efc7-4243-b789-406e514dadba
request-id: a96ed927-9c78-4053-51b7-08df582e7f18
X-MS-Office365-Filtering-Correlation-Id: b0cf26c0-339b-4f65-bbb8-08df582e9719
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|38070700021|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|10067099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info-Original:
 NhluTvGlmhNAAQKxJ7PhuvbBMUy92dJNuwcfdx4Ct0qIGDNWf2yJuKBwlIGChZV0NXLImU8Ut3Tp3G1Mknbu/IR0iCkloNAm53L4e9ov7xSpNTCDL1k+udH07QCZeOAoPuVz1sTjbmJQsQh8WI9SxX1d57U1D5Rum3yDMjRUY9hjoJgZu73uEPe7hC6sGHr11tprTR7Es/1MeI5Kq99jQQ6cZIXl1AKJPZPku9+3YK1x/LGnNF/wYr/85G+Q2gpH9bin/zxtU7+Ze9wQsbjIKL3LKmvOSoC10ZJ0S0IKefZDrQV6+JUVMZbXV7oYkZVz1TyBRZrZOkfmIFO0wFQt4P1gHkmboKWQT+iyT5M8mJ5OjlYhg7+wFhc52HIFP/pitwCVTzjIa4F3D8Hb/pIqdQexNZFgTF/LP88xprMQE3Tejm/1edYKZYPtgtEw4rJmSVi2tR3ZatcIFTW7qwqA+IqUwRs0KyWCQCKWNkzFUAQpwLxFVdX8QzI36MKd2F6lZuTXbSOZq3iX5s/wKt2MdCRS2MIe9jcfuL0oRjx5/VYhKyRvPz6Mq1dvb4XJe0GdxiTixlLhamSF4wyVF7dRVKlI0AKRP3d1iK6OTP9+HJguyuQ7QnuHCS4fYcUrvvebB3KmUibFEyVaq3c9OGZn1yhWkn9QTdrK9ORCXmgpfCXxLul41O+ZbnKLBSaycuqtlFvzdpwVAQ7+la4VWX9kdCbc9uUIV4M6h6lsPj4DutE=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(10067099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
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
 MQmWgHXzt95u88uDVpzpMeSA3++kdYA1+vhrI9UUsjpoQd2G1aYW3GZr9oF8b8ApRAs2diP3f+uqrwinTZJ0Ewj5CTm3TogGw3S2f6WuF1cJfCRSmijwsRLIwLkNirQGLcHTFNMfvrEezw1OairbY78HaBTnb1CIjrNGoynF+IeJKSoRiMtY+S9Dl8umiKbo3rtTC+m5jPLh2rpBpJ6YaQkRJDBCnXhw3BJ2VAUIgbwe6W2TnQpbeLi8B3HuDTw6wxvXXXB9u7C05amUlPk30Kf6NfzuMmPK+c+/2LmojaEnD30B2aXPqZGYzqovu1itpQZP3+A7QMHoknQug9DayQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB10845
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	a96ed927-9c78-4053-51b7-08df582e7f18
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|14060799003|36860700016|35042699022|82310400026|23010399003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ak5dcxLA0xCcyLaHPQuso7VdZC+PH6tWM2kA+Edl4VTWkgQBCtJEBxs+A5nyzHKAqi+891eEpwFno1b70E/PuhUy9PynTjyjULm+MHHTih0QyJS1WQqESTiVkkbcM0FV/un6q7hvdU/8+EoDTnyfTQvJhzCmWmjqvY5skMHalkUSZ1rS9GEcdcgji/rnYhlxIY8BJ/V60ZTrR6GEvr/Trf5ZSXvHRmXtACxSgYWJKlb+vIfSaW/9mRgFlLqCkvARGIyXZmRQJ1tMT+6UpkDt+CkftF0avvVQdLURu7TM3EW5Gi2oP05HyPsz/bPAcRGy3CXKEUSTVlQjUOcFc1YqSUnjTlhj7lginlgtZnproCiZeGK4zOKZar7s0ACDj184R7rkqC1A20TMxwNM+ITG/lt1JnuI1ShzRh1joAf4Rew0UpCa7199/QAmxaXHbDe69bdxEgc2r3VypQSidq1HiFQjgOXqvtOW0Lzc/6vuWy6UkYyAn17PaxykeW4q6wPpYoYKUKAtZ0V7Xf9FZ3lPz9/KdI1cZE6E6i84JWmhpcoCBubEAYVFpCr9gWnhKy3Y3ebRFVrHNcZdxLa9uqEu+2c4EzhbQbZPCem8xkMM/mRrX3FHSWWaBzz00CyLuXdE7gxJdpOd8FGi7lDGxiymql9DhrAo5W7Xs6RC+/Qr3xp2IZpSP+nKYb45HopcwcrNORGZj/w97b+iDPIu+2zcVg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(14060799003)(36860700016)(35042699022)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZICKdbHPoyso25vjl4pQ+ZNSbQAi7pEWK4w87zD1YdI0SW3W+Ol1j0DknchfN1/jxaA8j6MbLpC8pxFNcYHJ9r8p5gHOrH2goU8FC1wkhiNbo/BiCg230lbbHHXz/CJ1F1fyW9U+sQT1WY5OpjQY0/YFENCzLjNFispeEciJJnxAvFobhMz58vM7UWce30q8kUldiQ5hbYqj6Q57PczDOz6qepnzgOSvz7qhBCmK82WFM8/kaGg2ULJFY9SYBMGMMa39oMyHEfMdcataG3BSTzotQvqkc5434ohBD7xuo3Em+wwKj/dy3XSZgjfMlzXaJAmMBSIojoxJsKbPqSNZLHp41Ah2AzimwNDRZjug8VQhGM8Agbs/x8AHArbuy0yKj8tYcXp2318fCPYCe7hOB/2M4ZXbWcaquU/MXz85fuR8yVMNMRj2hx14j4M2206/
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 09:02:03.4964
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0cf26c0-339b-4f65-bbb8-08df582e9719
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6AD.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7501

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NClsuLi5dDQo+IFN1YmplY3Q6IFJlOiBb
UEFUQ0ggdjIgMi8yXSBLVk06IGFybTY0OiBnaWMtdjU6IERvbid0IG1ha2UgdGhlIHZQRSByZXNp
ZGVudA0KPiB3aGlsZSBpbiBXRkkNCj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRp
b24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDEgcG90ZW50aWFsDQo+IGlzc3VlIHRvIGNvbnNp
ZGVyOg0KPiAtIFtNZWRpdW1dIEtWTTogYXJtNjQ6IGdpYy12NTogdmdpY192NV9sb2FkKCkgSU5f
V0ZJIHNraXAgYnJlYWtzIElSU0VODQo+ICAgZG9vcmJlbGwgcmVsb2FkDQo+IC0tDQo+IA0KPiBj
b21taXQgNWJlNGUzYThkNjhlZmI0M2E5Mjc5YzY5ZTgyNWQyNzBmNmQ0M2NiNg0KPiBBdXRob3I6
IEppYSBIZSA8anVzdGluLmhlQGFybS5jb20+DQo+IA0KPiBLVk06IGFybTY0OiBnaWMtdjU6IERv
bid0IG1ha2UgdGhlIHZQRSByZXNpZGVudCB3aGlsZSBpbiBXRkkNCj4gDQo+IFRoaXMgY29tbWl0
IHVwZGF0ZXMgdmdpY192NV9sb2FkKCkgdG8gcmV0dXJuIGVhcmx5IHdoZW4gSU5fV0ZJIGlzIHNl
dCwNCj4ga2VlcGluZyB0aGUgdlBFIG5vbi1yZXNpZGVudCBhY3Jvc3Mgc2NoZWR1bGUtaW5zIHdo
aWxlIGEgdkNQVSBpcyBoYWx0ZWQgaW4NCj4gV0ZJLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvYXJj
aC9hcm02NC9rdm0vdmdpYy92Z2ljLXY1LmMgYi9hcmNoL2FybTY0L2t2bS92Z2ljL3ZnaWMtdjUu
Yw0KPiA+IGluZGV4IDkxODEwZmJkOTlhZmEuLmUyNzQ2N2I0MWM0N2UgMTAwNjQ0DQo+ID4gLS0t
IGEvYXJjaC9hcm02NC9rdm0vdmdpYy92Z2ljLXY1LmMNCj4gPiArKysgYi9hcmNoL2FybTY0L2t2
bS92Z2ljL3ZnaWMtdjUuYw0KPiA+IEBAIC0xMTcxLDEzICsxMTcxLDggQEAgdm9pZCB2Z2ljX3Y1
X2xvYWQoc3RydWN0IGt2bV92Y3B1ICp2Y3B1KQ0KPiA+ICAJdTE2IHZtID0gdmdpY192NV92bV9p
ZCh2Y3B1LT5rdm0pOw0KPiA+ICAJdTE2IHZwZSA9IHZnaWNfdjVfdnBlX2lkKHZjcHUpOw0KPiA+
DQo+ID4gLQkvKg0KPiA+IC0JICogT24gdGhlIFdGSSBwYXRoLCB2Z2ljX2xvYWQgaXMgY2FsbGVk
IGEgc2Vjb25kIHRpbWUuIFRoZSBmaXJzdCBpcyB3aGVuDQo+ID4gLQkgKiBzY2hlZHVsaW5nIGlu
IHRoZSB2Y3B1IHRocmVhZCBhZ2FpbiwgYW5kIHRoZSBzZWNvbmQgaXMgd2hlbiBsZWF2aW5nDQo+
ID4gLQkgKiBXRkkuIFNraXAgdGhlIHNlY29uZCBpbnN0YW5jZSBhcyBpdCBzZXJ2ZXMgbm8gcHVy
cG9zZSBhbmQganVzdA0KPiA+IC0JICogcmVzdG9yZXMgdGhlIHNhbWUgc3RhdGUgYWdhaW4uDQo+
ID4gLQkgKi8NCj4gPiAtCWlmIChjcHVfaWYtPmdpY3Y1X3ZwZS5yZXNpZGVudCkNCj4gPiArCS8q
IFByZXNlcnZlIGFueSBkb29yYmVsbCByZXF1ZXN0IGFjcm9zcyBzY2hlZHVsZS1pbnMgZHVyaW5n
IFdGSS4gKi8NCj4gPiArCWlmIChjcHVfaWYtPmdpY3Y1X3ZwZS5yZXNpZGVudCB8fCB2Y3B1X2dl
dF9mbGFnKHZjcHUsIElOX1dGSSkpDQo+ID4gIAkJcmV0dXJuOw0KPiA+DQo+ID4gIAlrdm1fY2Fs
bF9oeXAoX192Z2ljX3Y1X3Jlc3RvcmVfdm1jcl9hcHIsIGNwdV9pZik7DQo+IA0KPiBbU2V2ZXJp
dHk6IE1lZGl1bV0NCj4gRG9lcyBza2lwcGluZyB2Z2ljX3Y1X2xvYWQoKSB3aGlsZSBJTl9XRkkg
aXMgc2V0IHByZXZlbnQgYSBibG9ja2VkIHZDUFUgZnJvbQ0KPiB1cGRhdGluZyBpdHMgZG9vcmJl
bGwgc3RhdGUgd2hlbiBHSUNWNV9JUlNfQ1IwLklSU0VOIGNoYW5nZXM/DQo+IA0KPiBVbmxpa2Ug
dmdpY192NF9wdXQoKSwgdmdpY192NV9wdXQoKSBvbmx5IHJlcXVlc3RzIGEgZG9vcmJlbGwgd2hl
bg0KPiB2Z2ljLmVuYWJsZWQgaXMgdHJ1ZS4gIFdoZW4gYW5vdGhlciB2Q1BVIGVuYWJsZXMgdGhl
IElSUywNCj4gdmdpY192NV9tbWlvX3dyaXRlX2lyc19taXNjKCkgcmFpc2VzIEtWTV9SRVFfUkVM
T0FEX0dJQ3Y1IHdpdGhvdXQNCj4gS1ZNX1JFUV9VTkJMT0NLLCB3YWtpbmcgdGhlIHZDUFUgd2l0
aG91dCBleGl0aW5nDQo+IGt2bV92Y3B1X2NoZWNrX2Jsb2NrKCk6DQo+IA0KPiB2Q1BVMCAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2Q1BVMQ0KPiBrdm1fdmNwdV93ZmkoKSAodmdp
Yy5lbmFibGVkID09IGZhbHNlKQ0KPiAgIHZnaWNfdjVfcHV0KCkgLT4gcmVzaWRlbnQgPSBmYWxz
ZSwNCj4gICAgICAgICAgICAgICAgICAgIG5vIGRvb3JiZWxsDQo+ICAga3ZtX3ZjcHVfaGFsdCgp
IC0+IHNjaGVkdWxlKCkNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
dmdpY192NV9tbWlvX3dyaXRlX2lyc19taXNjKCkNCj4gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICB2Z2ljLmVuYWJsZWQgPSB0cnVlDQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAga3ZtX21ha2VfYWxsX2NwdXNfcmVxdWVzdCgNCj4gICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIEtWTV9SRVFfUkVMT0FEX0dJ
Q3Y1KQ0KPiAgIGt2bV9zY2hlZF9pbigpIC0+IHZnaWNfdjVfbG9hZCgpDQo+ICAgICBJTl9XRkkg
c2V0IC0+IHJldHVybnMgZWFybHkNCj4gICBrdm1fdmNwdV9jaGVja19ibG9jaygpIC0+IHJldHVy
bnMgMA0KPiAgIHNjaGVkdWxlKCkNCj4gICAgIGt2bV9zY2hlZF9vdXQoKSAtPiB2Z2ljX3Y1X3B1
dCgpDQo+ICAgICAgICFyZXNpZGVudCAtPiByZXR1cm5zIGVhcmx5ICAgICAgIDwtLSBkb29yYmVs
bCBuZXZlciByZXF1ZXN0ZWQNCj4gDQo+IEJlY2F1c2UgS1ZNX1JFUV9SRUxPQURfR0lDdjUgaXMg
b25seSBoYW5kbGVkIGluIGNoZWNrX3ZjcHVfcmVxdWVzdHMoKQ0KPiBhZnRlcg0KPiBrdm1fdmNw
dV93ZmkoKSByZXR1cm5zLCB2Q1BVMCBnb2VzIGJhY2sgdG8gc2xlZXAgd2l0aCBubyBkb29yYmVs
bCByZXF1ZXN0ZWQuDQo+IFN1YnNlcXVlbnQgU1BJcyBvciBMUElzIHRoZW4gZmFpbCB0byB3YWtl
IGl0IGZyb20gV0ZJIGJlY2F1c2UNCj4gdmdpY192NV9zcGlfcXVldWVfaXJxX3VubG9jaygpIHJl
bGllcyBvbiB0aGUgaGFyZHdhcmUgZG9vcmJlbGwuDQo+IA0KPiBPbiB0aGUgcmV2ZXJzZSAxIC0+
IDAgSVJTRU4gdHJhbnNpdGlvbiwgYW4gYWxyZWFkeS1hcm1lZCBkb29yYmVsbCBpcyBuZXZlcg0K
PiBjbGVhcmVkLCBsZXR0aW5nIGRiX2hhbmRsZXIoKSBhbmQga3ZtX3ZnaWNfdmNwdV9wZW5kaW5n
X2lycSgpIHNwdXJpb3VzbHkNCj4gd2FrZSB0aGUgdkNQVSB3aGlsZSB0aGUgSVJTIGlzIGRpc2Fi
bGVkLg0KPiANCj4gUmFpc2luZyBLVk1fUkVRX1VOQkxPQ0sgYWxvbmdzaWRlIEtWTV9SRVFfUkVM
T0FEX0dJQ3Y1IG9uIElSU0VODQo+IHRyYW5zaXRpb25zDQo+IHdvdWxkIGFsbG93IGJsb2NrZWQg
dkNQVXMgdG8gZXhpdCBrdm1fdmNwdV9oYWx0KCkgYW5kIHByb2Nlc3MgdGhlIHJlbG9hZC4NCj4g
DQoNCkkgcmVwcm9kdWNlZCB0aGUgSVJTIGVuYWJsZSBpc3N1ZSBvbiBhIEdJQ3Y1IEZWUCB3aXRo
IFdGSSB0cmFwcGluZyBmb3JjZWQuDQpJbiBhbGwgZml2ZSB2MiBydW5zLCB0aGUgdGFyZ2V0IHZD
UFUgb25seSB0b29rIHRoZSBwZW5kaW5nIFNQSSBhZnRlciBhDQpzaWduYWwgd29rZSBpdCBmcm9t
IGhhbHQuDQoNCkknbGwgbWFrZSB0aGUgaGFsdCBsb29wIGV4aXQgd2hlbiBLVk1fUkVRX1JFTE9B
RF9HSUN2NSBpcyBwZW5kaW5nIGFuZA0KSU5fV0ZJIGlzIHNldCwgc28gY2hlY2tfdmNwdV9yZXF1
ZXN0cygpIGNhbiBoYW5kbGUgdGhlIHJlcXVlc3QgYW5kIHJlbG9hZA0KdGhlIHZQRS4gSSdsbCBj
aGVjayB0aGUgcmVsb2FkIHJlcXVlc3QgZGlyZWN0bHkgcmF0aGVyIHRoYW4gc2V0dGluZw0KS1ZN
X1JFUV9VTkJMT0NLLCBzaW5jZSB0aGUgYXJtNjQgcnVuIGxvb3AgZG9lc24ndCBjbGVhciBpdCBh
bmQgaXQgY291bGQNCnJlbWFpbiBwZW5kaW5nIGludG8gYSBsYXRlciBXRkkuDQpXaXRoIHRoZSBm
aXgsIHRoZSBJUlMgZW5hYmxlIHRlc3QgcGFzc2VkIGluIGFsbCBmaXZlIHJ1bnMuIFRoZSBXRkkg
bWlncmF0aW9uDQp0ZXN0IHN0aWxsIHNob3dlZCBubyBkb29yYmVsbCBhZmZpbml0eSBjaGFuZ2Vz
IGZyb20ga3ZtX3NjaGVkX291dCgpLiBJJ2xsDQpwdXQgdGhlIHJlbG9hZCBmaXggYmVmb3JlIHRo
ZSB2UEUgcmVzaWRlbmN5IGNoYW5nZSBpbiB2My4NCg0KDQpfX1/CoA0KQmVzdCBSZWdhcmRzLA0K
SmlhIEhlIChKdXN0aW4pDQoNCg==
