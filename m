Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218426;
	b=0J8oMVXuAmVFQEAzREupytwRnyokaheMufURyS/Xn1d1EkKts8/IyGFl2HxWkMNTPj3L
	 9MSfR8upxPoMNGHN77vdvkkW8eK/EgveS763rV6Xut+QMFDs64Tu/GKwoPJ8+FKJKX1sr
	 UDxGYgURYLcleEpiqudVOAEgN5MN/44MXz+vvOj5GRhzdvD2kwRE1iGVuMFemLMNiHTVm
	 xhyaILOQqNEF7eA8TnlfO6p0xk26NLSQHkxiz/k534/exTXBRbkcuoLSBD4YBR86OMVSX
	 T9dcWY5dGkwNpNyrWC/OSK75CQQlcBZDrWgtDRgynu9yKJxKKW1BQ5726bLJqXfh1bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218426;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:nodisclaimer:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oBBOIXSz9msJp/x8mWAsTFNjXs2m229kPjMOLEdEoZA=;
	b=oSYuOb8RNMqwskdfCs0dEceOfhH+jtwTl1JtRdj7EhWdkUYX/CXekwqOkZtjzteCXSe0
	 z3gSTVK3imuUDPuEEx1vWIc6ZUmKROtYdzZudCmMF+9cTdMIloXrT3V7vFamvXH87y6z4
	 MT4mv/yww+bNAZNW7kbFW/gPz8MDy9SLIJvGJ+fuEQF8elW0gOx9rVzRbmoVncl3FdzNa
	 V7r4V/MtvpbaMlgmeueXiyjGz9ED1OE3m77zKFRnLGUZ/G0eDGVv3Lc2Tk6S3UbZql0lM
	 QHRW4W34cmHd/sPvapVjJIqmypCYx+2MI7J+aJLMolG6CzvlG9sAxbnIEjZPmOw+acg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=rUP2EYTC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.23
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010023.outbound.protection.outlook.com [52.101.84.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C242606A327;
	Mon, 14 Dec 2026 03:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C242606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=rUP2EYTC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z6BpKz/rkk0xbBb0ytBIgcjL1yNKL1u/uePMtyASpyyFUkO4YEXA2EFkyYN818ifFxjgUaE38Ti37bvoo8J3R6E1TXFjHpZoTSejHRxkYTYpBUfNs86dZUF/mOKzmHTiGpC8XRNQXKmZ0yfa/QQB1qm+EF523nzmWNa7Rcb/PiNFc4Mrl4x4RdMVPbAslNLTSs7YEGCwJm93M4hAElEScOP2U4HnLH4vT0Vo38nTtNrJREzktg9ox9dNUoC7uPNhtLmYnPJ8RTfXT8y8BSPUcI8a17AN7504tRzWjX0ITJPN9ayXCh/7gP7Uhwby0bMK7KqnmD9OdosgY2kt0DW9lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oBBOIXSz9msJp/x8mWAsTFNjXs2m229kPjMOLEdEoZA=;
 b=EXg9vzkXgQ4aYF/Y0cdX2RRwbKxc5wl3tFk8d4xyaBUW4i4pt+uCl+9VH7S8yMalMRwuvP1/caWlmMccqZNX5ExRZF3umo0tulRxa6WhW6GcZsJSLgWgC7VOqlCjUeJV78mnBG0+Xu5TkMLhvizdXLABmIZ0zdXydkbnu2e+nui5ufpjcbg1w2Z9V6zbgh7wlqY6TKV0eefZF+TnoeprxBVNVzTvIeiMIkqLBQZFIayWYgFVMWbKIApZ3hDkKpZlcFcnxoA+KBipPybbct6b77j9I2ZYgHrEV1fLk6DV17G13W2C4dt2yvYa5RD5A6PmsFuF9hA1RmVs0aFmoOh9gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oBBOIXSz9msJp/x8mWAsTFNjXs2m229kPjMOLEdEoZA=;
 b=rUP2EYTC1E09ibcGgmpRtt2A3dbcsKpMPqgaOQyj8Ol2BbimOeT3rWO947QM+MI02GJLUiVrcHK3eW0eUSoc64sgPNFjzAzjdp8/fogMWGtwRPysgNlL+2ObvIWURRQ9XF/ph7Ba5f02lv/TlOVMG3LaVUHGs4DErGetowD+CPQ=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AM7PR08MB5462.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 03:20:21 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:20:21 +0000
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
Thread-Index: AQHdiulcvCoTgiFMnEqQXKb1OSbIw7dbGfoAgAC3vzA=
Date: Mon, 14 Dec 2026 03:20:21 +0000
Message-ID:
 <AS2PR08MB9786959E3B6B9B8D24187B4FF7502@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261213100043.741587-1-justin.he@arm.com>
	<20261213100043.741587-2-justin.he@arm.com> <878q1tnqd1.wl-maz@kernel.org>
In-Reply-To: <878q1tnqd1.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|AM7PR08MB5462:EE_
x-ms-publictraffictype: Email
client-request-id: ff17b1a3-3f6e-43c1-8c8c-4f63a827f0dc
request-id: 690bb830-a3a3-4127-08b0-08df59912f79
x-ms-office365-filtering-correlation-id: 690bb830-a3a3-4127-08b0-08df59912f79
nodisclaimer: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 FZj7sY8OJdt13wOpWUa7hx6uX1lR7mbDV0qy8G4YO6LePRHNIzMQpYdbFNgen51QggGAaW31libVOfM6kroWV0iDRNacWJeeQcQUi3s9RyPaKORFcsJNfK5d+INuJcNkPElTCfj4Duo2neFOmXsgEBFRIf2gm/E4cmw65hb6iq3v3zKds0n3/SIl2s5esIS7PZqz0BzJm4z2rs+/nu4JeKVndpbqK1EZVPscLiw14sFZzRERkHPVrMVVcyqcKouH37Sw/97cv27W8dgZ7A7BsK+4S256fRliuMM3m7XvSnEqnYdb6M6rwhe8qyJWg5Tsr/puowS6MAY/Lr+VTFf5feVlKlAhKqBRYUAmGgdlqqtyVhROEVioxd8Dr6TwYZ4c5xabr+1QlENGnVVyQw/lMEIByipOvIxo8i/RM1tybRLxHfsracf1rVDu5t6i3uqOOLCYWlzR1fVaOsJf90M+dsoy5oW9d4ALG0aRTs8AnVED2hpZVLQJhH0VqcSiHwBKAgIgHP1gkUT+nm23liZU+IV9J/BhTdyINkQ404ypdiMvGt93GgNPtmBQuNz/Mzf5AQQ4Xe/pAEgIj4nIWdqcqfnow8TqiEDZIPIaV/WNxD4CRm4tfWSV5+mtLSr5YEZJNpr5IeVZ1j5FcaWEVFopo6xoJUTcokddWfRiOUH/GIiaj/vszogQp+bTsBMbUlXCvvyD/DXWF57iH8NWTv9GuBpIQx5jFlwsZUqec5Df6KM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?nXWaPBU3SGWrKFdP8H8Jrqj9kHl8Z7EryQGA4FI2DBxF1aVabbswZK/g/d?=
 =?iso-8859-1?Q?BmSarsMHUspGOPkzdq7uW9foUKhj/yOPii474zZDAR5804OBBuizKj4PZY?=
 =?iso-8859-1?Q?4qCPXpUpB8DhUR2Pa2ZlTEVEGb09QuF2vHODhKPheWUe9zoRnLrYYXBsn0?=
 =?iso-8859-1?Q?mVvYOyOB5DIlFKyCRFJ/LeSD5ZY3BWaUa2E4pJSXX1QBiLoKFcdroxYlyR?=
 =?iso-8859-1?Q?Dj5dlgRUJ33TiuXO8KZzw7XC+dZ362RzukgB9lht2CoQzWvRGhlhBpFy1q?=
 =?iso-8859-1?Q?L0RxbWThBoChNgCn1MS5GgLXdAC1LQUdeB7qj9T35l1q+4+EtQ1WZ18CzJ?=
 =?iso-8859-1?Q?YwkGGpHkZFyduGhPUnlh/Vf7Gz7+MFZpoRG1v9cmY9eehbi8cFgHMJ7saD?=
 =?iso-8859-1?Q?hsvMc6ZLmyWZPiDS1+QTyOtFLx006NK2YQsh01CK5RKEaDzwukBmCYBCcZ?=
 =?iso-8859-1?Q?aMBTY8Prnu54A5HQrvAFeihNgqU/x1PioVI/rUKYS1LxtdQZdDVrXjZaNK?=
 =?iso-8859-1?Q?0bl3617wNJHTwFkzcBjioRVWXj3u3KoUumSg1RwoprqYDja9nosuS308M/?=
 =?iso-8859-1?Q?Xtme0DnwRlWhv20cS85hEtZaq3kHIZA+EylXcMmEo9FQk0gyKsNhvpPkJ4?=
 =?iso-8859-1?Q?Acijin2Qwsb97bZxkGq9wuuudHaNnwZRvnXbHpiwqpJ9c9ed6fum4/kuh3?=
 =?iso-8859-1?Q?6lrLCjDofSQgcMBVBd5r8YJBBxjp+L4W8m1vciv8k3+Xo8DQVE7oZwhFs4?=
 =?iso-8859-1?Q?hGrshAUrHooPvPsiLw1mqoRydTEw+D9lp7QLa0IWS3jw+UJbTrA4nPm5ei?=
 =?iso-8859-1?Q?hwtaWKPTavxyPLW6kcEBm4lJAXtqP9/F9cBZNULpbICiHPtQV3YoyrKw42?=
 =?iso-8859-1?Q?1VvcwskTD3vKJ+/7aMGpRsmUi7UZmDkBZI06LVO+MiJkLoIwY152EazKU0?=
 =?iso-8859-1?Q?Jcexf2ZpV5Xswb7IYOtvcDf5INhX2//PzFeaje+HL11HF8PuBPyGEWc0uh?=
 =?iso-8859-1?Q?CMa5F0tZHQH7SBgTyHpcYugnaZv9pxOZXZ8wc7QFOftCwbmSyBI7y0Upha?=
 =?iso-8859-1?Q?k+o3qqrRJHKnCz1CHKxfz9oondB0hZm1DKP0/R8LrnlVsZlEFZ8psEE1ho?=
 =?iso-8859-1?Q?zd4xBUKIO1WLSGrn54JXelG/8M6ZzTkD/m62QpuDTvvEeglaTDGhm0FxMA?=
 =?iso-8859-1?Q?O80eR4h87wq4xo6I14QgOyCM1eA1WO4E+IEGrobLB5xENLph98d42tJiB7?=
 =?iso-8859-1?Q?jkNlCw53p/ewaD0i9T11vM+BzrHxqhXMYwUSYqvG6BxZCjRuUD3btDX/GQ?=
 =?iso-8859-1?Q?P3j+s7vdc6qrBsAXzcge0/r90tLKXmGhZI1gMgfNgHpTyLz5r3hznFz3S/?=
 =?iso-8859-1?Q?vXUQrIfJ3F/bxcxj+yBgbUbEtVQV4Ou0oTzzoQcS8FAA12I9zofXWp2FyX?=
 =?iso-8859-1?Q?K6mQJu9LPUR6jbsyw5ChCCYeKx/9bwEcLSalt6TkrcWn6Max8Shno2Ku/Y?=
 =?iso-8859-1?Q?1j3xF9anOULdhK1RR3WT2fJDum1r3XKU2C692pqRcHu10cPdDgAaiztTNq?=
 =?iso-8859-1?Q?ee8a/910ZXI1rhMnt82/cxZFl1vOVos/QgoeeiAvcgTt8KwKlRtoN7H62i?=
 =?iso-8859-1?Q?NZV0SQn/EXF/w44ifbmJ58O+Ty6QDCDrHz2qyYBcJtuGTBc5izKXZMXg0u?=
 =?iso-8859-1?Q?AsAb30kBbZ/vBgGOavK/pMwYTUM5S3VHymR1Bpl+WSITJlNkYpG0/vhGgE?=
 =?iso-8859-1?Q?J0LRuRdIHMUaNoEjdia1sLXo+m/6j8IQPI8svXHIWulWgQeWFTOJHcOICY?=
 =?iso-8859-1?Q?c0t4LQ6kAgSPpPtYE7PqibSJducrYxmTliSCEjUfrjgT7/pGphzG?=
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
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9786.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 690bb830-a3a3-4127-08b0-08df59912f79
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 03:20:21.1431
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n7k3xs5NHeq9PyVr6DtWA0eHlyxMTyffCMEPWY0zpgAISAL9JcNgzVUwkrfMZymJ/jCHw+v6o8P2bbiV7/oD0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR08MB5462

Hi Marc,

> -----Original Message-----
> From: Marc Zyngier <maz@kernel.org>
[...]
> > For a GICv5 guest, kvm_timer_vcpu_put() takes the host timer IRQ's
> > descriptor lock under the runqueue lock. The descriptor shares a lockde=
p
> > class with device IRQs. An affinity change on a bnxt IRQ can queue
>=20
> What is a "bnxt IRQ"?
>=20

I used the Broadcom bnxt driver as an example because it registers
an IRQ affinity notifier. In my reproducer, I registered a notifier
on a UART IRQ.

> > notifier work under its descriptor lock, closing this cycle in lockdep:
> >
> >   rq->__lock -> desc->lock -> pool->lock -> p->pi_lock -> rq->__lock
> >
> > The timer PPIs have fixed affinity and no IRQ thread to wake. Give them
> > their own lockdep class in kvm_irq_init().
>=20
> Honestly, this commit message makes no sense. What is the relationship
> between taking the PPI desc_lock to clear the active state and some
> random device IRQ changing affinity?=20

On sched-out, KVM takes the timer PPI's desc->lock while holding
rq->__lock. When the UART IRQ changes affinity, the IRQ core queues
notifier work while holding the UART IRQ's desc->lock. Queuing the
work can wake a worker and take p->pi_lock.

The two descriptor locks share the same class (irq_desc_lock_class).
So lockdep combines the two paths and sees a cycle through
p->pi_lock back to rq->__lock. The timer PPI has fixed affinity,
so it can't trigger that notifier.

> Why is it something that needs to
> change in the KVM subsystem? Why aren't other GIC implementations
> affected?
>=20

Only the GICv5 path clears the host timer PPIs' active state in
kvm_timer_vcpu_put(). At that point the scheduler still holds
rq->__lock. On earlier GICs, KVM updates the active state on
sched-in, after finish_lock_switch() drops rq->__lock.

KVM already knows which PPIs it uses for the timers. Giving them
a separate lock class in kvm_irq_init() leaves all other per-CPU
IRQs alone.

I'll explain this in the commit message.


___=A0
Best Regards,
Jia He (Justin)

