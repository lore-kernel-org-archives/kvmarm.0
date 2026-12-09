Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860439;
	b=CT+giUqqJvOE5OS0Yos0UWwx4K4+FxumD4KzuHV4uQFc+4j+QgcOBCVYQPr0PeBhXTg9
	 zeVoNseKjo0CDGJI7S7lC6gHg/ZRU8VN+ee22DOMuge0gUene+cHPFlNwCDhHAZ5RygFC
	 XkB7xMQrjSFg246zM2sTyFfdFajEF+/0Vui3nKHwmkBiGkgeJJ/PBIlUvfOjqzZ08QiFL
	 CCz+t6gdx/WZEfdfJNZwjM/SbVT/LO/I1O0hr0rIEPh/XCqvjn4ueKu75yqsmd9+zAJJa
	 MoSCnkVv4Xia54rYYy72TKlPq71BHdS+V/Ef5liFsuOFp0Cn91e2urUMYwsZUnIQtAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
	b=SsNG9pI6TvdSM3Z4Tp3zKvGOLORdraiDLo+C7RVHZvvWlN9GF00YvNKkbef5QMS2th3Q
	 KT4RQs/Mv70lveOm4oRtNG+aUuua6ozjS9HNVImV6gv+/QozqcldPv3M3EC1+VXkrn0WZ
	 TVg5C+4pUk27maAEWROXRmoNUvTnho2NThbeiYuwIvAg342DixUzeH2J0JVn+M2Gpp7U9
	 IY3nlfO82L2DNJzmJAUOIj1nRZkpku9MxL+6zIhhGriQykfkZnLNVWgn9Eya67U2ttVXK
	 zSDNFCuIe/PnpbpmolpOMU6lmlZfppwVF2h1z2le9uAda9Qr6XVJ6Pg3Z48qg0yUuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B71oI17s;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093B9606A327
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 23:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B71oI17s
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4e937c5bd4fso1359914b6e.2
        for <kvmarm@lists.linux.dev>; Wed, 09 Dec 2026 15:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860438; x=1797465238; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
        b=B71oI17sdXXVRXFzwErvnFjd8VWyaL4pO1iurqMVdRObTc5GMyAynlWeKuT0ECDRDh
         FiiKUut9I4bk7CkM4U/VJG1stMcgieEykJmFNeaGYMbsG1rYnRY/H/G/oMyOKALILyPm
         Vn+CUySZSTRirYrMVzFRw+8QxU6sS2PbF4kS3ahRNMWNapNo9ENA8h6WkZ2qyF0J4PJ7
         gKmOWMeMdgEtGi8flJ1IzvoKGJuoCetYGDjuOAXG3Fu4w1b21h/4u6tbAc3d7QCH4aEM
         uvIZj+QIRvBEMIiBLSxOFKQRo5nDOJ60WE71RdeAFsj54+9PRHTdHGJrCP9KPNOO8FkV
         QEEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860438; x=1797465238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeeAHGuCv+6dFs/SV/83TiuH2heWd88VO8qliyrhBOM=;
        b=JvAL+ECO4sxfGaLcog2mlUeaotnM5lDk+UKtrZ824Y3P78jC5sW3gaV/7WUxwSS3hX
         ED6eMKkm8MH5dThjYP/g4CMsESjKY5GDs0arVlDmPw5xSIkI7iIqdEGm0k5oIkYH77x6
         t2YXi4v+mW8NdNGOK1DO+M6jV4c7vOBY3oN3Tdg3QCTPlTTt+6+c5PduMLQcQuFcgsoj
         wiaWLzcPflE9CLbFQhFi2uLQsh5nUFSqJh7y1v0joYXcNIWNximvughAsudK6Rl4QUO7
         AOUw2UVBEstoT1cRBaWW99JIfL0BI98Jsdx87PIi9rvyfvM2e5aQD1IFEgSRoIoUi8TJ
         EyAQ==
X-Forwarded-Encrypted: i=1; AL+hErGs4ezQh52TwLZYZ0mwCrMo2B0YNTtienfqsmTKAZSs1YX0SnzbWXA9LrS38QfzRvVMEOQJ8AU=@lists.linux.dev
X-Gm-Message-State: AB4q+uG7a2Xb/0+FAt7Ba7ckyv+NbYR5PJr/DbQKu6aPtU3dgwX1cDf0
	R1mROBKKt01ksWtl1ZWwws3wsW4fgggJtPRHd39GTsmexncUATDk1RpxUr3q1rZGJ416R58uggX
	GHlikpKHambXsQzP6mveHQwdAdg==
X-Received: from ioyy19.prod.google.com ([2002:a05:6602:2153:b0:9c7:7259:cd7e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:10ce:b0:4d6:90f3:74ad with SMTP id 5614622812f47-57f93f4ffa3mr4287771b6e.45.1796860437622;
 Wed, 09 Dec 2026 15:53:57 -0800 (PST)
Date: Wed,  9 Dec 2026 23:53:57 +0000
In-Reply-To: <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com> <sashiko-outbox-257655@kernel.org>
 <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209235357.2232994-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>, Marc Zyngier <maz@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, sashiko-reviews@lists.linux.dev, 
	kvmarm@lists.linux.dev, kvm@vger.kernel.org, Oliver Upton <oupton@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 05:48:55PM +0000, Wei-Lin Chang wrote:
> So either we take the potentially O(N) scan, or allow identical entries
> to be inserted. Both are not perfect, but other than these options I
> can't think of other ways to deal with this unfortunately.

I see three options for patch 2:

1. Custom augmented rbtree insert on mmu->guest_s2_mappings, breaking
   ties on equal nested.start by nested.last, canonical.start, and
   canonical.last. Keeps dedup O(log N) with no extra struct fields,
   but touches interval_tree internals (__subtree_last and rb) in
   nested.c.
2. Keep v4's interval_tree_iter_*() scan. Simple and uses only public
   APIs, but allows an O(N) spinlock scan if L1 skips TLBI across
   distinct canonical IPAs.
3. Drop patch 2 and take patch 1 alone. Avoids both tradeoffs, but
   still allows identical duplicate entries on parallel faults or
   -EAGAIN retries.

Marc, which option do you prefer?
