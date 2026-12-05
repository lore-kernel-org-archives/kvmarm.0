Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.54
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796470152;
	b=Ycai+49JOZBArBIKerfXfkLrkS/62iS7trvcVfxXFjgOpa2Vy9zo1B9Fghw8qK1JbRUa
	 Pb8at93hKP2wqs0mZP8l934CGigAhQpYgVGkWjvfHqpIgha8Eojc2rDtaI8r4B4pPdK3N
	 fjOjadLHVUXHyCy4FnO78w5nL8zhSXOifY8jTWIIxICdO7lD++5xRbyXbmtYAH/X8T/kq
	 YYaIoyXw2cOG5GdnCfBLNxHhiJOT5P6l6z6F61VOpBi0+xN1U+wnP2UnTl4hIfCZIiBW3
	 LdP2wrc6cJf/3gD8PQsQfJQOsHeMCg0vS5ayazdP4UQ4SKeBLGLL3BzBvLmZYWmHOsw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470152;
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
	bh=OYzeMEEYTgZoqID5/FzBWjIjizCtwIozuYi4U5XviTc=;
	b=xRpQUs0YhGrI1wbjJgTnQT6ZJeR/KzVIZ1PKQmZBAc1XtjBcynxtm6huD7FeHIJxjXWg
	 /5VketFOyLUg2i5WoK5sgnKxH6T+pZh45xs826I/QefDDZNEROQTWMWP+EhFHBXfGsxRA
	 /XpAXu7RFwDmo0Vhwz3TePBgbyqxUQsJHcSJY67RFRTZQCfj+E389Fs2mbSz5QAvpSQ0e
	 S8Us2FPwTOGiJumINZ3Nw256CsnNjbn+1m9NjtR0qeRhJswngwCl2c4rIyk/fEy8EI/xZ
	 fvIaAjhaW09U9pfRXfkoa0VMtyMGA1VrDj+WOdGfr4ucgDif4D6rJyXKQENVBorBUMw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VHKmkV0n;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VHKmkV0n;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.54
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011054.outbound.protection.outlook.com [40.107.130.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355D2606A333;
	Sat,  5 Dec 2026 11:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VHKmkV0n;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=VHKmkV0n
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=vV4BzMwnfSC4uZDkPg19gsSj6ca35T6KV6KpxpOsZN8h59Cd0GVyZDIGO5DU78E4qMbegGkA8wSIMYWOfnrpUoXRCPpRTKZ6BRFgfOf+Td/kjKRhm8eooAKuoDZLLvW+I7mRu4ocLMmtf/7q4MLWBKJwqQJ/yzSbSPJ1QH2TFDQU7h1G3LtbkBCbT3nBDva4eA8xI+ZVkl2jhI8VQxExOAELpPnNOZSBIc64vq81qhGnLYP5/BskC3p32vwh5vZ19zeR+LIpcNeGR5GTYuuLSNyV2yPmtaQD1qB9XPIQZYyAbmp8hteDMDrK3veBEy0TJ0DKaowrBrMF8I45ouNhvA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OYzeMEEYTgZoqID5/FzBWjIjizCtwIozuYi4U5XviTc=;
 b=B0hO6Jc54oRKFuTCFsMl7JV+mlK1KKVj7NdlQ6EewSwOJdI7Dj8oA/6O0j0xa8+Ke1fZ7n3F3Cu+bAnyK1LYKSMVPmaE9LLqjQBL/F002LTI23OsvTbz+oG0gYDcjSJ8CXAUZU09iaC+tO/HEcJOlUaDE74JlIN9c9uHl1XNDQJgy6l+szsVWLRo8H3h9ZdcW/sSxORm4rjCRvYkEruI5P4PL8f4pc4DjrblvIZW06ExZAjUhVd1PNi1W8nU8UXcZcMW6LiRcnNI/BFpU1SasL1VFraKpzZnmysU6zVakFx90hFO/fAMZMm2CgGKketTVos08rSRlvdjJAXSpXx58g==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OYzeMEEYTgZoqID5/FzBWjIjizCtwIozuYi4U5XviTc=;
 b=VHKmkV0nG3qDjVKCRmLoV33TZUvWQy5ENiX7FR61SBFPXV3R/8/j/Ji+YN7+xj3UPcOLMnzIX03bQnTHvlikXL7ZsLkHF1Cjoj7+Muk0elGiBBeGvqmQMsZPln094D/xfFjc8tpAfazEAkkLX8FY7AO3E1yMQBDTnlxzJAkWwdY=
Received: from DU2PR04CA0266.eurprd04.prod.outlook.com (2603:10a6:10:28e::31)
 by AS2PR08MB9572.eurprd08.prod.outlook.com (2603:10a6:20b:608::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 11:29:07 +0000
Received: from DU2PEPF00028D02.eurprd03.prod.outlook.com
 (2603:10a6:10:28e:cafe::49) by DU2PR04CA0266.outlook.office365.com
 (2603:10a6:10:28e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 11:29:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D02.mail.protection.outlook.com (10.167.242.186) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Sat, 5 Dec 2026 11:29:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QwLhBFTFg1LsrpOZXTeMaYE3r1GwEBYA4TM1dw3y+AHcoN2fHl1HTRNqYlZF0Vcbnxi1BG2TZWubaq5PtrnfZYIWzoCo/Tanu8u1BtF3VTXfTXR520hs8hqLKT9OAwHXMWCypR/+S4uZRUc+/5B5wwhqCZxYoiD2zAHBbfZRVcucBxaTrU3wkExiNXxvCWnXOC95FHF6qmZ5g3+4bHlst0Nr5L64JtugVRQ4LmKICJk4MVIYnrtVlLA4D0FLTjEk6proouSemWmJfUvhOWAwRC2FCDz238lmgGMpw04wLlpVeSqNvAVh/aoGZhDTKCBe2iIKwGfcDg66P35ATJnuNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OYzeMEEYTgZoqID5/FzBWjIjizCtwIozuYi4U5XviTc=;
 b=IfETyBhkrjyuMtGcEqNzizQTH/WrqJdoBZiEP57yRPz4bIpT+TMeTDu34ZtHoiHdAKe6mz368k3bbQFRnA+TREHe8JaIWruefWpsR38ArOCPWsk0+Mtkc3p3Xmtkb2HmsLmUj8qzDvcfKiBhorqDeJ1g3kaImnLWnUq7CGS3BX4ZH9rmsOvevf0+5UioSHvktcTKGmSjL23/8Y4yFeWV0BD+ObvIZGAQs3YZjTQFUc+AYCS1VX2AY0ihrrwGCWh+pWTdUdxtnH0s4y5eWHYxU8g0ZykKiYSvUQ95TxPd+WTfuQgmYDf1wGgHtIvvBq5FdNwfJhq7OlwWhNjd81+6SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OYzeMEEYTgZoqID5/FzBWjIjizCtwIozuYi4U5XviTc=;
 b=VHKmkV0nG3qDjVKCRmLoV33TZUvWQy5ENiX7FR61SBFPXV3R/8/j/Ji+YN7+xj3UPcOLMnzIX03bQnTHvlikXL7ZsLkHF1Cjoj7+Muk0elGiBBeGvqmQMsZPln094D/xfFjc8tpAfazEAkkLX8FY7AO3E1yMQBDTnlxzJAkWwdY=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by DU4PR08MB11102.eurprd08.prod.outlook.com (2603:10a6:10:577::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 11:28:34 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 11:28:34 +0000
From: Justin He <Justin.He@arm.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, Marc Zyngier
	<maz@kernel.org>
Subject: RE: [PATCH v5 3/3] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Topic: [PATCH v5 3/3] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Index: AQHdhKTmO24eJcqOrU+5egRELnAxDrdORI0AgAAInuA=
Date: Sat, 5 Dec 2026 11:28:34 +0000
Message-ID:
 <AS2PR08MB9786BF8E6C17D8B91DC2F4B5F7492@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261205103844.3405166-1-justin.he@arm.com>
 <20261205103844.3405166-4-justin.he@arm.com>
 <sashiko-outbox-251419@kernel.org>
In-Reply-To: <sashiko-outbox-251419@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|DU4PR08MB11102:EE_|DU2PEPF00028D02:EE_|AS2PR08MB9572:EE_
X-MS-Office365-Filtering-Correlation-Id: e2973ae1-22ce-4ecf-7ff7-08df52c2f92f
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|56012099006|4143699003|10067099003|11063799006|261026121527099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|261102123227099003|261028144727099003|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 a23TTtmbdWs6udpBWdpwF27Svd2I+XpQnULI26QHLCIG/L1g8d5agHN6+Huaks1iTUbNnm3njJAB2WWLGr7Sekpfe9K6Vu6zPsnzEVJy938dZv7Kx4/YYHvMc1BiFmy/4NoVcF8ENSBGtm8RIAinJLk1Mo8OmEqcMEJFmsPVR/C3kpequiMaAujYSF8OFiEGERfcTVfUHn6KN9YcKOQwcyscx0nWiinkR5VFE4uDPuEvJ6puwzXL6x+cNw7EYXfigWTdR016J4oMpnOce6FF6C7bXXiA84WS3NVkJuPcLBdCDzlljHMXpCQjawAUbYHK1xxoL0HQUxASSkBh7JeEmK/A7TjaHN+LJT/psknwrzo9+NYg0kxORzjCJWu+5V9SdpfSnaJtwJogH7D2WarfMsG5BoOmY+aLUQ6M3MCUvsiHt0S1bAHw7kkI550eWOKXJVnflOM+/qQKi98hNsfWf8xSmqKpzS96QlzppgvcApFxhHd7Zl3xO81mu7nbjGVbl+6YoSYr7D0nHNz+B9MWGRbTvtz57vZJZxa+zERf9vYH3aZFECnlWvJ0WelOW3aRTWTUn7OO5PmtqhI5xIYTfPxM7wvWEdS0PxQ9SE9aY9T3//OH4FBgCU8m+CiYVIG4gNopQYgd2s/r7QLMazpBWnWAo93tUGp7x08k1VbLkr8=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(56012099006)(4143699003)(10067099003)(11063799006)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261102123227099003)(261028144727099003)(6133799003);DIR:OUT;SFP:1101;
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
 YUGFTSmairO7W1D2b+rz6PjR7yz04jmLq7h+g0ruk/8xBxJ3zzLkuZiHuHlNa9E3FcrMhMcLTN4tTZ/W+ufZ2Smd96Cz8WzkZnghoe31zwKoN+BkC8fwKpL1gidvYLSz5iq7aL3Bi+fO4PpOMgOGm6yp1r/roSm2bL1mWfE9/CHH2IgYY9DKJ2gnvd7RWC048Q6TThCYXo4aFXPsnWeJ9l0wJCnkWQK/g55Y45fZH2nP3HvNgT7OtggSmhrNw3ofnLKMsNt9GMWqOBzz+mKOcFL9CLvi0nQoWaM+vW01vSDSPeMqQHKt5h2h7jtZ65XkIyHS1cf9kyzhFbdN5DgtzQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR08MB11102
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D02.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4850bef4-8509-4bdb-48ac-08df52c2e5cc
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|14060799003|1800799024|36860700016|376014|35042699022|23010399003|11063799006|4143699003|6133799003|18002099003|22082099003|13003099007|261022105027099003|56012099006|10067099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	E8/Mf2eYQS0yaoTGQilE+vS7ajvZDn//pqqBW3JsqlxhkBaXLY4e/IeVPShwxNn3Vz66TsqzQoLIqzxh7DnOg69d+CvnSSLE6DyGjAnqeyPfG4ZimSqtv1UU2PzIE0mHlKtb1XYEWoualgBFNZz7PUjqGU9Vx5cp9rYPmGy9XCNypdz6rB5ZBz/O1jV6b1HPDXZggk3eSdjR5jGs2hVTCeFBtdXY0jUtDtobUgsjS0tShlyQMckwD0jGa+59CMaJ5oJ8qA1uu/oXhQhM9/YkmH4ZfgySt4jqlgtd5QpTbQEvDU5jGEln3wx4xW6l+saeN7r0/ubazqY4Txcmr5WYtAhEsE2McAc2hBdatTsH2E9nYb+YMB5pAszMGRNkVk39JvryADk/7CuzG5RgJGf5tja+Xmkf4KvV5fZpGdAK428lU/kMf0jwomBUhB1vwoN0bK+Hs8sV5nx5/hjHy2m8Wyj+C/f/Dzn5JXaoQduUv7FQWjotTuIPqIOynWtU1tnQgNosyTG7PQSLTQiV3aFYCau6DsD8z4IsN6nJqVYNgAHQ6NJqDW0Fzap+LM9RFN5JlYuQ+dQVgk6Nd2pUDNnzcewrqH0GY3hvQnFAot9dlNNsuqZlG5tLnzbjPFRvV7iR6T3OTRp01/SQYTkNyM5jpg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(14060799003)(1800799024)(36860700016)(376014)(35042699022)(23010399003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(13003099007)(261022105027099003)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JIIOkSBtWU+BojhJnOKytRSwYi6yL5tY5wcR6pR4FWI21d+EZLcQ/u2AIiorNU1UHxtUJjL2hQsPALL+EBDiXb7gZe/jb8HJ9IEX/5DfM3f73YGkolSWTY/cCXUKH1B3MQ8ZtnXpuBAWq45+6ep1faBOs0mACyydWSJcNaV0bRBcwOcZb5DwUGqSmyOvjOKs20Cfmnmnyyi+IlF7ULRY4BkrIQLXGLUOjgcKqtPEoJpsDd2Ie8+C7bWICp5ROyovytpMLOTbjd3H/7BCbaSkPFP+pblP6l5KCxg0VtJ8Ql2ROUi45jwH6jub2zUJPWC0Rswz67DMAc/OB/jaCtUhBRLfHo6jAyZBZl3AY4bNt3V36J5FDkJnKirVPvObAiUne2aqhfcnkeoBSw/IHMZa5PxAKJsWaPx7l6V0DKhMCwAL38GG4uLYVrObwGAzhiav
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 11:29:06.6698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e2973ae1-22ce-4ecf-7ff7-08df52c2f92f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D02.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9572

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NClsuLi5dDQo+IFN1YmplY3Q6IFJlOiBb
UEFUQ0ggdjUgMy8zXSBLVk06IGFybTY0OiBzZWxmdGVzdHM6IEFkZCBhIHRlc3QgZm9yIFZOQ1Jf
RUwyDQo+IHRyYW5zbGF0aW9uIGZhdWx0cw0KPg0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJp
YnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbA0KPiBpc3N1ZSB0byBj
b25zaWRlcjoNCj4gLSBbTG93XSBLVk06IHNlbGZ0ZXN0czogdW5jb25kaXRpb25hbCB0aW1lZF9v
dXQgY2hlY2sgcmFjZXMgd2l0aCBTSUdBTFJNDQo+ICAgaW4gcnVuX3Rlc3QoKQ0KDQpJIGNvbmZp
cm1lZCB0aGlzIHJhY2Ugd2hpbGUgcmV2aWV3aW5nIHRoZSBjb2RlLiBBIGxhdGUgU0lHQUxSTSBj
b3VsZCBjYXVzZQ0KYSBzdWNjZXNzZnVsIEtWTV9SVU4gdG8gYmUgcmVwb3J0ZWQgYXMgdGltZWQg
b3V0IG9yIG1hc2sgYW5vdGhlciBpb2N0bA0KZXJyb3IuIEknbGwgdGVzdCB0aGlzIGFuZCBnYXRl
IHRoZSB0aW1lb3V0IGNoZWNrIG9uDQpyZXQgJiYgZXJyID09IEVJTlRSICYmIHRpbWVkX291dC4N
Cg0KU29ycnkgZm9yIHRoZSBjaHVybi4gTG9va3MgbGlrZSBJJ2xsIG5lZWQgYSB2Ni4NCl9fXw0K
QmVzdCBSZWdhcmRzLA0KSmlhIEhlIChKdXN0aW4pDQoNCj4gLS0NCj4NCj4gY29tbWl0IDcxZDE4
ZGE3M2VlZWY4MjY4ZjY1ZTY5MGQzNmE1YmYwNzI0ZDM0YjkNCj4gQXV0aG9yOiBKaWEgSGUgPGp1
c3Rpbi5oZUBhcm0uY29tPg0KPg0KPiBLVk06IGFybTY0OiBzZWxmdGVzdHM6IEFkZCBhIHRlc3Qg
Zm9yIFZOQ1JfRUwyIHRyYW5zbGF0aW9uIGZhdWx0cw0KPg0KPiBUaGlzIGNvbW1pdCBhZGRzIGEg
bmV3IGFybTY0IEtWTSBzZWxmdGVzdCwgbnZfdm5jcl9hYm9ydCwgdGhhdCBleGVyY2lzZXMNCj4g
Vk5DUl9FTDIgdHJhbnNsYXRpb24gZmF1bHRzIGZyb20gYSBuZXN0ZWQgY29udGV4dCB3aXRoIHJl
YWQtd3JpdGUgYW5kDQo+IHJlYWQtb25seSBwYWdlIHRhYmxlcyBhbmQgaGFyZHdhcmUgYWNjZXNz
LWZsYWcgbWFuYWdlbWVudC4NCj4NCj4gPiBkaWZmIC0tZ2l0IGEvdG9vbHMvdGVzdGluZy9zZWxm
dGVzdHMva3ZtL2FybTY0L252X3ZuY3JfYWJvcnQuYw0KPiBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRl
c3RzL2t2bS9hcm02NC9udl92bmNyX2Fib3J0LmMNCj4gPiBuZXcgZmlsZSBtb2RlIDEwMDY0NA0K
PiA+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjAxN2JjNjNjZjk5YzQNCj4gPiAtLS0gL2Rldi9udWxs
DQo+ID4gKysrIGIvdG9vbHMvdGVzdGluZy9zZWxmdGVzdHMva3ZtL2FybTY0L252X3ZuY3JfYWJv
cnQuYw0KPiA+IEBAIC0wLDAgKzEsMjYwIEBADQo+DQo+IFsgLi4uIF0NCj4NCj4gPiArICAgdGlt
ZWRfb3V0ID0gMDsNCj4gPiArICAgVEVTVF9BU1NFUlQoIXNldGl0aW1lcihJVElNRVJfUkVBTCwg
JmFybSwgTlVMTCksICJzZXRpdGltZXIgZmFpbGVkIik7DQo+ID4gKyAgIGRvIHsNCj4gPiArICAg
ICAgICAgICByZXQgPSBfX3ZjcHVfcnVuKHZjcHUpOw0KPiA+ICsgICAgICAgICAgIGVyciA9IGVy
cm5vOw0KPiA+ICsgICB9IHdoaWxlIChyZXQgJiYgZXJyID09IEVJTlRSICYmICF0aW1lZF9vdXQp
Ow0KPiA+ICsgICBURVNUX0FTU0VSVCghc2V0aXRpbWVyKElUSU1FUl9SRUFMLCAmZGlzYXJtLCBO
VUxMKSwNCj4gPiArICAgICAgICAgICAgICAgInNldGl0aW1lciBkaXNhcm0gZmFpbGVkIik7DQo+
ID4gKw0KPiA+ICsgICBpZiAodGltZWRfb3V0KQ0KPiA+ICsgICAgICAgICAgIFRFU1RfRkFJTCgi
JXM6IHZDUFUgbWFkZSBubyBwcm9ncmVzcyBpbiAlZHMgKCVsdSBleGl0cykiLA0KPiA+ICsgICAg
ICAgICAgICAgICAgICAgICBtb2RlX25hbWVbbW9kZV0sIFRJTUVPVVRfU0VDLA0KPiA+ICsgICAg
ICAgICAgICAgICAgICAgICB2Y3B1X2dldF9zdGF0KHZjcHUsIGV4aXRzKSk7DQo+ID4gKyAgIGVy
cm5vID0gZXJyOw0KPiA+ICsgICBURVNUX0FTU0VSVCghcmV0LCBLVk1fSU9DVExfRVJST1IoS1ZN
X1JVTiwgcmV0KSk7DQo+DQo+IFtTZXZlcml0eTogTG93XQ0KPiBDYW4gYSBsYXRlIFNJR0FMUk0g
ZmFsc2VseSBmYWlsIGEgY29tcGxldGVkIF9fdmNwdV9ydW4oKSBoZXJlPw0KPg0KPiBJVElNRVJf
UkVBTCBzdGF5cyBhcm1lZCB1bnRpbCB0aGUgc2Vjb25kIHNldGl0aW1lcigpIGNhbGwgY29tcGxl
dGVzLCBzbw0KPiBTSUdBTFJNIGNhbiBzdGlsbCBmaXJlIGFmdGVyIF9fdmNwdV9ydW4oKSBoYXMg
YWxyZWFkeSByZXR1cm5lZCAwIChvciBhDQo+IG5vbi1FSU5UUiBlcnJvcik6DQo+DQo+IHJ1bl90
ZXN0KCkNCj4gICByZXQgPSBfX3ZjcHVfcnVuKHZjcHUpICAgICAgICAvKiByZXR1cm5zIDAgKi8N
Cj4gICA8U0lHQUxSTT4NCj4gICAgIHNpZ2Fscm1faGFuZGxlcigpDQo+ICAgICAgIHRpbWVkX291
dCA9IDENCj4gICBzZXRpdGltZXIoSVRJTUVSX1JFQUwsICZkaXNhcm0sIE5VTEwpDQo+ICAgaWYg
KHRpbWVkX291dCkNCj4gICAgIFRFU1RfRkFJTCguLi4pICAgICAgICAgICAgICA8LS0gZmFsc2Ug
dGltZW91dCBmYWlsdXJlDQo+DQo+IENoZWNraW5nIChyZXQgJiYgZXJyID09IEVJTlRSICYmIHRp
bWVkX291dCkgZW5zdXJlcyBhIHRpbWVvdXQgaXMgb25seQ0KPiByZXBvcnRlZCB3aGVuIF9fdmNw
dV9ydW4oKSB3YXMgYWN0dWFsbHkgaW50ZXJydXB0ZWQgYnkgdGhlIHRpbWVyLCBhbmQNCj4gYXZv
aWRzIG1hc2tpbmcgYSBub24tRUlOVFIgS1ZNX1JVTiBlcnJvci4NCj4NCj4gLS0NCj4gU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA1MTAz
ODQ0LjM0MDUxNjYtDQo+IDEtanVzdGluLmhlQGFybS5jb20/cGFydD0zDQpJTVBPUlRBTlQgTk9U
SUNFOiBUaGUgY29udGVudHMgb2YgdGhpcyBlbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRzIGFyZSBj
b25maWRlbnRpYWwgYW5kIG1heSBhbHNvIGJlIHByaXZpbGVnZWQuIElmIHlvdSBhcmUgbm90IHRo
ZSBpbnRlbmRlZCByZWNpcGllbnQsIHBsZWFzZSBub3RpZnkgdGhlIHNlbmRlciBpbW1lZGlhdGVs
eSBhbmQgZG8gbm90IGRpc2Nsb3NlIHRoZSBjb250ZW50cyB0byBhbnkgb3RoZXIgcGVyc29uLCB1
c2UgaXQgZm9yIGFueSBwdXJwb3NlLCBvciBzdG9yZSBvciBjb3B5IHRoZSBpbmZvcm1hdGlvbiBp
biBhbnkgbWVkaXVtLiBUaGFuayB5b3UuDQo=
