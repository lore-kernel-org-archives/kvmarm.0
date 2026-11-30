Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029567;
	b=wLVnlHJir7h7NIrE40eFavl4X4cgJH3ejXjyS60872NaDNwbxFLiwVMWc7X8mw/at34/
	 gIw1OFWBpWK34EaCwDq1uMv3RSRIx9wmIkHVRP3yxerDrtL4xUbUy+xJJ6rdyYhiMPfDO
	 dficXTn6Z6kqPTb5G/tyr7kd9UKSbxnUAn6UA4mF/iEDQRgemc3hhusUhFuWv+rJ8O3Gh
	 UP0iGTvBfN+iVVJn/so3xmG5VfF3hgw1Ypz/7suUuUhDzZ015TKAHal723KdERXwth8Ol
	 G+dFpz4qbXAg7OVRMZX42/1TBGgxqgX0oFF9/kWqgXjwqaksu86i0gsjtmubtwXmovw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
	b=KJ7sucGO4gKrKfhH0wBxhMLzLYJVN5cgsOHkXkgdK5by7YXh3rRU3WvwUMqEfnuDqYKs
	 o0qTTlpdbN/GLetIeeSLAVX8qI/OwlerS4nUzNyatrEEP4l3JLAuYriCv1YIPiJPL3Ec/
	 UdEyJsY/m6p9gQHHnvLaXY6Ekcgt5joY7VrjMGtPMIxYG9QsLiSLbVYVOnT7gOpNIQTch
	 q2d5xNEtRqevkBIUCFUD5bwnoe/AJQhmrgL7XN37biDyF+y+Bm6QGykhBuaKXfE735jM9
	 rVSupAriJEpdsliN/K05c/THKPsi5V1Y1BFlru5r+B2for/XiOk/9UVBaiejbFmPgfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPQw4KQt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDED1606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDED1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SPQw4KQt
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso8164e87.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796029565; cv=none;
        d=google.com; s=arc-20260327;
        b=BETAS5QzK6aaNqfo4wbGQ+YBW6iyX20SZKSHMMvKnb/Gd5QqW0hwW3kx3+f+md4oJ3
         VNZzMb0J+OYhf0c8PZX+s773bGWOLtg/j3t/dR3bSbuPOa/MmClNekPSK++0jDffiVOr
         ypjkCt6tKuAc2jlCOBw2CGMQ7W930eltj+UFTeYRXIplRHZmWCI6BxmULrkR3u0NEbTo
         Vs0vW2cDaXHdvH75bd7qtQgFTd6lBxr6kv20+eFEWDfIHXb+AJwPS2iWS9oB3dQNI5oG
         hnLj33oAXD0mCjFEBKR7jJwQPauIs/XH+kLqTAC6Xxx9JombjtsCTiQG+DXkYy04BxEK
         /Gpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        fh=XnufOruiLo7anLqRdBb6VZPAomhqLcfZyRRi/8Lus1Q=;
        b=dxUeDnfte/rmECzLapH0h+obHhDGsgdxGUoi3MIV2oePMM6gJ4gA8/LhZidHXMssHY
         EYXBNJBPqxiat7HSYqS0ngj7np1wAkf4KvK/YKIn6e+tFLLPFkCo+2K1U2dqM1Inuj/g
         /PqPMOKSKNN5buKdTDudG6iUO4zBzk6lXUptcdvXWxcGYiqmM+ZXn0ipzNBQSDG/IQO6
         CrCqKLcBM0GMfLmYO6O92+qpVz4WAP1q1RaRGAabi/5YC0EzhRjjt49y6aEjHpykWs/G
         VSAddz0t4EsWVVkT34vIiF3zx1UFclOAgLnYoOcdsuM57fl6Vr/BRMkLH8m+Xxnahexd
         f1GQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796029565; x=1796634365; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=SPQw4KQt8j6MXhXk+0YhSx3G6ymfRAdSZHf+6/58wIbLzy7HxdHMeKPuFCrG5Nrvii
         UVhNW0RTarXa9m4/Roou5VkAIqGZqvPraIu3yfXAJxAmw6l8kd2LVLEkJ0LZnDA/WopA
         hBbpxwGS7WVKbrM2mI8o30RVK77Cjz3qQQ9am/Z3rHBSvnuEQQMVu8VSHOXhB6uzdPDe
         EdL0a+0d2JTc4iMtEd4MdlPOS1229N/+PUpGk2v6IYwlWwgpXWEe+WgjCbDHW5aHyy4A
         vTvzsO8Z9dMyxLynMiNCS+WxZ/D4vOnEHuH0uwSYyWytgvmDzd9y/zuEdOv3Yd0Y+lHX
         jKUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029565; x=1796634365;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=up2n9drZHSQp+Qbzvw4qHNPQlERdPiIqGg9nqAEKmnM=;
        b=PSOcJuk6Yl6QRPNb7KFeNTOnFlXVrG0aS29u3NHdnepcaAhrYaCMIh3N0MQaKGlQWY
         Bdveety+WOuLpC9cwenOW04RKioh5KsEX0YGLJlTDF8GJaL0dIHweIkso71cAL6gNAMj
         DblizAXvC2EkxbHugsWZB0CiVbQfiLvxIHknnQb7i8PTE2wi2WZ6OFV/Np07T2DVyop1
         A4MSJOFNBhi7eZZvs3MZHHEa9UryEyIu8md2F64UlzpY+Iu1tb1XkPGNZBakihSZBBJv
         /gS95Xsu2j7HJtqvMTHKHjEm5pGT+SwL54p2rQ/h4ALsFX7IHRmxsk/AoLvvZ+XY8iGW
         OsHA==
X-Forwarded-Encrypted: i=1; AL+hErFoLY/dSCVsCBNr9Gfei3NxQ1VvAeuJK4rlKcWIjTm6voJgPwylNRBFLmozoPBVrCXkazYygek=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Mmqk7KGhXccQEfbudIVkFCkgH9bfUcBCpZcr4YZgrDfoQOSKp
	5IruW1xZswBEyem2F547wlUu1KrkTNYBpDlH4uK4wPHXqs/wfX5nOfdC7mlPzgQoqiuD3UIw3Ux
	KraplaKuRVO4kHPb8gVxOWC2vR8kjbScKLJFV8TEP
X-Gm-Gg: AZFdTZfoKf/ZvEZDPy4404tOGmBQ2kevEVISTY5gY7PAXX1fRdV+FT1feVVTBntOoSe
	AvN06+tEMNA7aF+VhJbLpWnrVHCRwNtr0r3t0hfv0ag0iEs0/MchHpmntFqgPFaX20+vDMJbVmO
	esHXrcdTnzFXrTZQEOrkvkNTNjQfm0NaZA7Uxsz8bNWeSXop5vrnQ2OSptakrrXvwjh2uLwfroT
	syy9kzp/fLWiQLdZHsjeLghiku8dTT+nbLqPdPbtueMZo8HlveVLjOPCm69qVtQZ7j3ZWHivu9N
	vTzlYY2IJydOyMqvG67SLao1evbFON1qRq1sHr26iM+PFtb+EHv8xHlFyY2C3y0YYLWJwqSfs0O
	zFXNkOVvc7kO4Fwo5m4l2eqV0j9oWGh528WopyaF01Dxs281K6dhnY54onkSjMygJPcSPbSgyDp
	Hn1Lm7UvA8XPhoWtpoTH4AFLz8PQ==
X-Received: by 2002:a05:6512:3ca7:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c21a26fab2mr922211e87.12.1796029564703; Mon, 30 Nov 2026
 01:06:04 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-9-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-9-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 09:05:00 +0000
X-Gm-Features: Aa3M54qUB40ZHe_xbI62ZChc_Uagnw9CCD0nyRdW-bTVp1qSTG-2TNI8cKgQNfU
Message-ID: <CA+EHjTz54b-0pNe6qQ_=BCiRLmPEVpcjN4SNSfy3xPK_M6JsMw@mail.gmail.com>
Subject: Re: [PATCH v4 08/11] KVM: Allow architectures to reject memslot
 changes before invalidation
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:28 +0000, Steven Price <steven.price@arm.com> wrote:
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The next patch needs to reject changes to a realm guest_memfd memslot
> before invalidation. KVM currently invalidates the slot and calls
[...]
> Move arm64's existing pVM checks into the new hook as part of early
> validation. pVM invalidation uses no_stage2_unmap_range(), so the realm
> case motivates this hook. Keep resource preparation after invalidation,

With the Realm memslot restrictions in patch 9 being dropped in the
next version, is this hook still needed? pVM invalidation doesn't
touch stage-2, so the pVM checks could stay in
kvm_arch_prepare_memory_region().

Cheers,
/fuad
