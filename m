Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798007378;
	b=TUYNMYjT71VYIxhCimg8ZuNDChYOtvxu3idpXi4mFSiwPYlcNBoOVC2a7I7E7SUfD46d
	 9WY4sDPXCyhw4kswgtB6lJ1W+2sVASuDfMwYJPIci2irKFaZLwQJQfTe/rrwINmQk67JA
	 gOyFUSdGB1qT8vCWrKnq+4Pl5k2cTMUeTPOmn0qLhWlFrT53BMGnQfmYbCS2g3UT5Snuh
	 dS7j/LRuBdOoOq9EF4WQG4fKOlQfYqQy6rxJbpvFjVSlx9cvK7uVBBb8UKNc6hf8Q0n1r
	 3O/zbMDzP69Nt1hqy/tcHFMAchZ2UnNFFUQCFkX8Op9u7byDorezHQSBqPTjEFsQmjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007378;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Deferred-Delivery:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yU4bdVdjZ2/b6Mb/vpDBT8gp5cVABXkt9gHvbQNYuk0=;
	b=12DkATfCdfwRFVBP4FbE6NHyJfhy5rpfCmbGtTZLi9T6qZbC6j1iR8tS/zOUJGbpiamS
	 whkMvO+R3d0Hb5TaYA/cgD3InllMTIjAn9wX/iQY0Z8bfwrQT2hRdSrm2/w61d/3ueDpl
	 Z4WePidxWp2WQiTnYdrv0IvcJRE84ye/NoMBf3N9KIQTWl09cfioEjz5I5D8ZuTMFhqlo
	 NUZ22nVG5vKXPBQ+9JpBbnxqrYUHMm6ZTu/yhclP3Ok3YFLnJM+LmWa9RPK6yCh8iHaHZ
	 3r/4iBGaxL19n0u+lIFcZUwRM6x6Mhs1NjxIO8/QIADCZLaBOLdXM1BQqMa1rUHd+/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=selector1 header.b=kKqHRO4P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.32
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010032.outbound.protection.outlook.com [52.101.228.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8226A606A33E
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 06:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8226A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=selector1 header.b=kKqHRO4P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IMBk9s9zy+v69TAnC1bnzn8r3XO+fNuPoq+BJEFVYnQIhYRQBWKjApTRIDFx2DrT9soOF77nZ1B5FD/PyfigX2y7j5wh5kb5GrhgNMbloWdCHDi6onm5ZHGC0wAycqzb4gun7BxYlm7SMtAJe5hVbP/wKDwlLnGaGmo4DQrlG3Gm7Y8k3xewBpkwZ6Zges8o3BqyKc83NkERtIGgfHvTyXE6G21E0313bZpNpZNn5APyMinn7zevTMj7xayeobBlj7TvVC98Etla7Qenp0fdyNzi5EfnvGb2uuzTXeISSIyrfzT1pbYvAlyzFQcGOFg+EpPdqvo3D4Wjhef+pt5/Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yU4bdVdjZ2/b6Mb/vpDBT8gp5cVABXkt9gHvbQNYuk0=;
 b=p0OVbLMmB/IrQiTnZp9YdWhkw3hVKROq00pBZWU54duiaL1Rtl0HQMb0mMrl67tOpWxNC+8Z9OCOPD464s1NLeE5jD4oFriW+XWa9F3Q0yTuy9XBYVKYe2QNOIqs1FRRNx5lUGIpBjF60EDDmViyO97LzZrpTtFTICcA0KR/tIW/kRs3huR9RF93Da72eQo9gPmmr1o/t8fW3sRNRaaQ+OverNeXWOK1BWQ9sdwd1KmDLwSLhUGxTcUCwK1iFHwEOKm/7SNfGt0fSkYSyFzn8qT4dDy6+8a4MwTG35r6UHPp3ONYgP0ZTnP0n/9ItMYrdc+y9mu5NJaHM/nCMhzZiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=fujitsu.com; dmarc=pass action=none header.from=fujitsu.com;
 dkim=pass header.d=fujitsu.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fujitsu.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yU4bdVdjZ2/b6Mb/vpDBT8gp5cVABXkt9gHvbQNYuk0=;
 b=kKqHRO4PtmNvJFWdEktwKSb0nqtpnEtRo437XwP70RrKiUzofKSou8SfKBDCZ+/1kygUaMwqpa4o53k7DNW9fVfnAMjgwgFHwlq1MgeyGrmebyHjBQGla0eNpbN+YIJh8twY6DAV+vCcosISUuU3A8aHu75BRWmMmC3fx5Q7zI/5m9BlMEEJE2sOhoCjQHmQzGefw8V7EBZp6zbG9wdLtkwJGE26s3JXL++e20/DB/HLlkOOGURnHYUl13QxM7pTg0TeCINzPfqmnr9YMDOXtHR3esgb8F1/TOCAjyKEE45GKHC8pM86Kqvxq73sUjiHWYDltw3YUYbOSYtp44R7Ww==
Received: from TYKPR01MB884413.jpnprd01.prod.outlook.com
 (2603:1096:405:3f5::24) by TY5PR01MB18393.jpnprd01.prod.outlook.com
 (2603:1096:405:3e5::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 06:29:33 +0000
Received: from TYKPR01MB884413.jpnprd01.prod.outlook.com
 ([fe80::c712:1f24:a770:a4c5]) by TYKPR01MB884413.jpnprd01.prod.outlook.com
 ([fe80::c712:1f24:a770:a4c5%2]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:29:32 +0000
From: "Tomohiro Misono (Fujitsu)" <misono.tomohiro@fujitsu.com>
To: 'Will Deacon' <will@kernel.org>
CC: Catalin Marinas <catalin.marinas@arm.com>, Mark Rutland
	<mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Marc
 Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec
	<radu@rendec.net>, Oliver Upton <oupton@kernel.org>, Fuad Tabba
	<fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Vladimir Murzin <vladimir.murzin@arm.com>, "Kohei
 Enju (Fujitsu)" <enju.kohei@fujitsu.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>
Subject: RE: [PATCH v4 2/5] arm64: tlb: Add tlbi workaround for FUJITSU-MONAKA
 Erratum E#030001
Thread-Topic: [PATCH v4 2/5] arm64: tlb: Add tlbi workaround for
 FUJITSU-MONAKA Erratum E#030001
Thread-Index: AQHdfjFkBgcZXxm2+US9wWl/mI75ebdfwh4AgAqDM5A=
Date: Wed, 23 Dec 2026 06:29:08 +0000
Deferred-Delivery: Wed, 23 Dec 2026 06:29:08 +0000
Message-ID:
 <TYKPR01MB8844137E8D4D3EE7B0AEA5BB2BE527A@TYKPR01MB884413.jpnprd01.prod.outlook.com>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-2-3395c415bbe4@fujitsu.com>
 <ayKOftiBboFbiEgj@willie-the-truck>
In-Reply-To: <ayKOftiBboFbiEgj@willie-the-truck>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_ActionId=8fbebba0-1378-43ab-97c9-d039ce2153f9;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_ContentBits=0;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_Enabled=true;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_Method=Privileged;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_Name=FUJITSU-PUBLIC?;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_SetDate=2026-12-23T05:47:36Z;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_SiteId=a19f121d-81e1-4858-a9d8-736e267fd4c7;MSIP_Label_1e92ef73-0ad1-40c5-ad55-46de3396802f_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=fujitsu.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB884413:EE_|TY5PR01MB18393:EE_
x-ms-office365-filtering-correlation-id: 4ce6358a-ce7f-46d8-9eee-08df60be1b3e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|38070700021|10067099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|6133799003|4143699003|56012099006|11063799006|3023799007|1580799027;
x-microsoft-antispam-message-info:
 lA7hWbT6rhfS6eIL49nhd1SSq9JmxcXDDIMzdxxjdvl4QVWnescucf35JBf6OvZPjaZXkWhqDj9uocEBiflUMM6Vh1pBOf5hhHyApdo4K+jTDwf1e1kWt6OUeo1Yi0/i39Yu6nP3vkzI1R7PWODxYEq0to27Uy5VZsVShyNsNyWAdh7bZB8C/VeXsnVB0aJtTl0O3KJ/WHklooEbN2ftBY7idS78N4vaode2kYECLRpHIVmtGbpH9w+Sr9sN3WYv3wng2ZoMlidOe+fwonwrkmFqTGuR/jgLVYLEHX+LEP9JBI92FGAfvYpPYjwdr1fS+xGyN+NGjRO1kK+eQZmhAsvQPYyNhh9/W9VrB4V+f3/rXFzdJ2Y21/gs/I4Jsn//oEapsZY1B4lMo6fh3ibR2xkA3hB3jle43RLCD+c0924jGYAjxv7gF7JndTRDAmzCsF5YslpL2PESx5Y6SveLIAX43YCnyEXEILp94wK1nOadHrLYJTKt68DggdTzQzk4xEdHXI0s/QI0rrZ9+f062WIcF9+gNxviACsACLb6x3dCkNAmF3GOkHxY9kCbH/KPej3z5JLm/d5Yotxin31Xb4WtApaxIM6t9RSMKu+OlTs3t+dW+RgdSyKz7+W4n6PUxR9OE16UIg7WropQO5d6HsO8O3qWrKe5qXgKN1vKqaXqq4InJ/To5f1rzDa0bitvpQgcIP+wneEP5eYsmhnOiA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB884413.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(6133799003)(4143699003)(56012099006)(11063799006)(3023799007)(1580799027);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-2022-jp?B?OFlIYWxwL1FMUzFGdE9vK3FrYzlrNUt6NDJWUUp4SWxIM0xwZXVTS3VR?=
 =?iso-2022-jp?B?MXBFdHZieTFXSmh6bGF4TUJpRHV5WTR4OWJLbUdOUEkzcW90ZHUrY1c4?=
 =?iso-2022-jp?B?TXJ5RkllRXR4RmF4THFUM1lsNmJoMGh5NFljdVdFdlRETktaVXRRYlJT?=
 =?iso-2022-jp?B?bVh1YjRlckpsd3lBRW9nejlWY09HOEk5V0JHRER1M3BMTkUvSUlHb1pK?=
 =?iso-2022-jp?B?Zmt0bTNITHRqT0RKQXYzeGZIczRuNHhtb2tUZ2dYUEp4dFBlTWprZEND?=
 =?iso-2022-jp?B?WFZzbXJSZnJKeGo2S3VJOEthc0N6ZFFOZmVUSHduaStoRXdyU3psREY1?=
 =?iso-2022-jp?B?WWtOL1JOSTEyVllxZS8vSlNvdWZvNkNMZ2NCMzlXaENnZVdPb1hBZkJw?=
 =?iso-2022-jp?B?R283dVJCS1VwTVZoR0I1LzhhdWxVMGkyTHYrQ21yUktVeHBWYTlVanRZ?=
 =?iso-2022-jp?B?RTRRUzFVUGYxc0I4dUtPL2ZwZFVMZVhoWHhXdHVwbDhaeUV1STFLMWxL?=
 =?iso-2022-jp?B?eS9PbkVQT05Ud1VYVGpnMm1tSGtWbVQzNVd1SzM1dzYrV2FaSStVTjBy?=
 =?iso-2022-jp?B?QTZJZ2RQUGNudWVUMFd0VWFsQ2c4b0hSWWZXclBWNjlNUnlMWno0SEti?=
 =?iso-2022-jp?B?VUlFZTJVRmhiTjMyb2R3TEE3R2ZuV2J2aVphZnFvOHFZVm9xR25yTmFi?=
 =?iso-2022-jp?B?Z3NraXhiUEY0Wm83dVBzUzgwMlZkUnhQRzhudjhVMjdiSEVvVmhhWTBm?=
 =?iso-2022-jp?B?emJiTkhrdkJRNmlIU2FkRFRuMTJSdXMrZitkRUJPRThOZkpOWEFxSVZl?=
 =?iso-2022-jp?B?MmpPandJeUlHQXNRbEZBWE9xUy9vVW1uZHlPQlY2ZXNwZGpkb2hsL012?=
 =?iso-2022-jp?B?bG5ycFJSSkVJaGpwMkhOaVYwZXh5WDNjZzNRNDZQV1AvUm9ubDlIeEZp?=
 =?iso-2022-jp?B?SkRsM1VDN0FBc3NxRmYvSUFpd3Q2UDVDNUFscTgvaWl3RmNNZGNHN2ZW?=
 =?iso-2022-jp?B?eTFxeW1ROEdwbDhiSnB2c0FvVUs5QTd3dUE2UUdvVTlWcTVRZlU5Mktp?=
 =?iso-2022-jp?B?Rm5GcGRXOGc5cUowWUI4OHJoVEVsZDNsYlExYm1vRE1rMmZWb2MyNXVS?=
 =?iso-2022-jp?B?aU1IdS9uSXZvY0N6OWIycTRpTzBHcENEdzJFMVRhMWpFci9MSzZEZEtB?=
 =?iso-2022-jp?B?cWhXRy9wOS9QTnJja25QdnhkMHdiZEpScC81TzBTK1EyOGIvU1lNTHFQ?=
 =?iso-2022-jp?B?UWxyWGtOaFBQZHZqaC9Obm01aEJPalp0UCszQTJUajJWcllKdzByalI4?=
 =?iso-2022-jp?B?WXJVMkRGVnNYWGljLzh5bTJQeWtHZnA4VWRpdVNVOHZXdm5OaFJNbkda?=
 =?iso-2022-jp?B?T2l0TFJFNzNNeVA1dnZ1RzJjamtjNDB5MVh1NHJIbnlieGIxQjRoRE1W?=
 =?iso-2022-jp?B?VjdOL0lsVTJkUTd1S01jSENLRWU4YjhDeUtON0phUnF5STBveUJkbHNG?=
 =?iso-2022-jp?B?VEVZV24rcGwvK1djTDJFVkh2NnFNMFVNeEI4S1YyMWliTVJZUWN2MnF6?=
 =?iso-2022-jp?B?U3lmZTMxcTBFcDZQaE5NZGlRdnpQM09FQUMya0VCbkp4YUVHNG1BZ1FF?=
 =?iso-2022-jp?B?OTNZL2dYdmRjaHRvdXE0NUQwRHNzTlZuS0t2VmdhMFBBRmNEWjQwbktH?=
 =?iso-2022-jp?B?TkhlOFBUVnJ5NHRrcHNvWXpjTnZ6Wm4wR1R2SDdRQWxNZCtnS0xPaWtp?=
 =?iso-2022-jp?B?M21oSW1XbnVuZ0tDZ2ZoOFZqQlErTjRBOU5XNDFlT3VsTkJQSXFCWkxo?=
 =?iso-2022-jp?B?QXZOVWpwNzFzMXBDTGp2SFBYeTFHdTVMM1pXZUFyNDlBWDR2TndzY0kr?=
 =?iso-2022-jp?B?UVZQZDY2Q0FVTEpxUnNkTGJYcEU3QldxN1JBbEczc2xTTDhCTTR4YVhl?=
 =?iso-2022-jp?B?Nm43QmJaZVNyb0FPQjRmdFZaZnlja2xsRCtjOUxwU2tBc1E4ZnZQS2hx?=
 =?iso-2022-jp?B?Rk1pYXRoSFlGaFNQejJReHB5ME9STk1idHRBcGh1eG1VcXRQVURkWFIv?=
 =?iso-2022-jp?B?dnVyQVFMbnVDb2RLdHl1UFBySnQzUEJXdlBuaHhtdi9HWUphY0xDRE5D?=
 =?iso-2022-jp?B?cWNNM20vWEJQcUYvdmN1WFNmMmx5K0NoYWxZR1cxc3F6dmplZ2ROUHdj?=
 =?iso-2022-jp?B?T2p6ZGVGVW1ickY1L2szTWwwWTUyc0pZNWQ1YzI1TW1DYWk5TzllMkRs?=
 =?iso-2022-jp?B?b0orcDg4M3paVEg2SFFXRkFsTndSUHJoUkZGazhCR05uaWFBZWg3UGcz?=
 =?iso-2022-jp?B?TXp4UStuNUwrQWFRa1J3amluejZDSkpOaGNEZjl1SnJSSmIzREsyZ2NX?=
 =?iso-2022-jp?B?ZFdlT2JCUmZLR1JOMTFiTGEwbG5hUVFTTEllR3ZIeVpHR0VUL20wQkpP?=
 =?iso-2022-jp?B?aWNKakh0SWxqWE5vTTRtbVIvcmdIdFlEWER1Z0dtbGRxTnFNaHpic1lG?=
 =?iso-2022-jp?B?Qm1KaUd0b0J1NXJLZ1cyaUtpamtOeVdncHRXNWg3ZktRN2N2YWFaN203?=
 =?iso-2022-jp?B?WVZXMHB5MD0=?=
Content-Type: text/plain; charset="iso-2022-jp"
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
	CXvlRit49XICTJr56Ool4skiyidV9ce6cknb/UANAYZRWH/SU/kl4mGADNzOLjVRCuKiZhI6zS8N0m7XbkUrMWt/ZDYPn8GwFstxdZ24dzRL7f9rAMBUCg0j5ohMialLcONdI/sfYNa7rauYkA3JvmGo3c+6zSz4baJguPpXF+015MgvLQPwkFFFDn9SQ/4tjtS3s4c/s6OsHcom7I2HUsjlIqDQANhx4rkSU3PmXHJlPVFE7sbvNjgP1PzkHeBILVx7VMEFDYdBFjb48QuL2BtXFTxC7JlIR+s+ZGJClz+FKCQzC0xezuSBn3T1vLHtElKPfesCjQGXhbZ4opaIdA==
X-OriginatorOrg: fujitsu.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB884413.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ce6358a-ce7f-46d8-9eee-08df60be1b3e
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:29:32.6771
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a19f121d-81e1-4858-a9d8-736e267fd4c7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7EujOLlFTE9ETFxMAgynmMBJ26XoWq8D5YFaeziz5yhVMkedx5sVhzb+eZijdIG5DwPO7k60WojYaSoZvv2zA4U7ZPtFxrBPB/r9ym2c2Zo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB18393

Hello Will

> On Fri, Nov 27, 2026 at 02:36:31PM +0900, Tomohiro Misono wrote:
> > FUJITSU-MONAKA Erratum E#030001 affects FUJITSU-MONAKA CPU
> > when using TLBI range operations.
> >
> > On affected FUJITSU-MONAKA CPUs, range-based TLBI operations
> > targeting a VA or IPA may fail to invalidate TLB entries when
> > addr[34:29] =3D=3D all 1 && addr[28:0] =3D=3D 0 for 512MB mappings.
> > The affected instructions are:
> >   RVA[L]E{1,2,3}*, RVAA[L]E1*, and RIPAS2[L]E1*.
> >
> > Work around the erratum by dropping TLB range capability from
> > ID_AA64ISAR0_EL1 before detecting system capability. This means
> > TLB range operations are disabled on both host and guest.
> >
> > Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> >
> > ---
> > Changes in v4:
> >  - rework patch to drop TLB range capability from ID_AA64ISAR0_EL1
> >    before detecting system capability so that both KVM/pKVM sees
> >    the sanitized reg value
> > Changes in v3:
> >  - disable TLB range operations on both host and guest
> >  - use ERRATA_MIDR_ALL_VERSIONS macro
> > ---
> >  Documentation/arch/arm64/silicon-errata.rst |  2 ++
> >  arch/arm64/Kconfig                          | 18 ++++++++++++++++++
> >  arch/arm64/include/asm/cpucaps.h            |  2 ++
> >  arch/arm64/kernel/cpu_errata.c              |  7 +++++++
> >  arch/arm64/kernel/cpufeature.c              | 17 +++++++++++++++++
> >  arch/arm64/tools/cpucaps                    |  1 +
> >  6 files changed, 47 insertions(+)
>=20
> [...]
>=20
> > diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeat=
ure.c
> > index a8a1a73ba1b8..caeb72935f2c 100644
> > --- a/arch/arm64/kernel/cpufeature.c
> > +++ b/arch/arm64/kernel/cpufeature.c
> > @@ -3998,8 +3998,25 @@ void __init setup_boot_cpu_features(void)
> >  	setup_boot_cpu_capabilities();
> >  }
> >
> > +static void __init apply_fujitsu_030001_workaround(void)
> > +{
> > +	struct arm64_ftr_reg *regp;
> > +	u64 val;
> > +
> > +	if (!cpus_have_cap(ARM64_WORKAROUND_FUJITSU_030001))
> > +		return;
> > +
> > +	regp =3D get_arm64_ftr_reg(SYS_ID_AA64ISAR0_EL1);
> > +	/* disable TLBI range operation */
> > +	val =3D regp->sys_val & ~ID_AA64ISAR0_EL1_TLB_MASK;
> > +	val |=3D SYS_FIELD_PREP_ENUM(ID_AA64ISAR0_EL1, TLB, OS);
> > +	update_cpu_ftr_reg(regp, val);
> > +}
>=20
> I think we should do this with an erratum entry that is checked when
> probing for range invalidation support. See how has_useable_cnp() checks
> for ARM64_WORKAROUND_DISABLE_CNP.

Thanks for the review.
Do you mean the approach used in v3? In v3, host capability was dropped in =
erratum entry.
https://lore.kernel.org/all/20261119-monaka-fix-for-upstream-v3-2-057df4d2c=
a3c@fujitsu.com/

I also updated kvm/sys_regs.c to sanitize guest-visible register but Sashik=
o pointed out
that pKVM code was not handled. To handle KVM/pKVM consistently, I updated =
code in v4.

FYI, I got following comment from Marc on v2:
 ```
 Ideally, TLBI_RANGE would be removed from the ID_AA64ISAR0_EL1 copy
 that the kernel has, and KVM would simply inherit this. I'm not sure
 we have a good way to do that other than doing horrible things with
 the override masks.

 Otherwise, something as simple as forcing the ID_AA64ISAR0_EL1 reset
 value in sys_regs.c would work.
 https://lore.kernel.org/all/86bj8t257n.wl-maz@kernel.org/
 ```

My intention was to implement the latter approach in v3 and the former in v=
4.

Would you prefer the approach in v3? If so, I think we could update pKVM co=
de as well
or may restrict pKVM on MONAKA.

Regards,
Tomohiro Misono

>=20
> Will
