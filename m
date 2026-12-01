Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796154983;
	b=GgmxNn5q9aN4jZ4zXg9lsdRxi4puOYcH6fjf1mVPYyOfQbBlRr+eHbXnEt064bOmrg/m
	 AbH/sHYWz9MY9BuC5/f9qSNEWNLsBNdOlZvdCvz9gHk+u98Pf+dcfE+flnuAfhoiYDiWL
	 j3o+wELfTJDI+k/XvNf5HJqiFgN4ZmYTgM6zp6ahenKhHLhOTMxQ7ZcHDv/7CWZ29sqRT
	 Pzf78YFoDpabn/VEBLFmtCl6unsZfR9EDcdPudrozUYzIHCgTLF3MGIBC42viPb7sz3mK
	 YkxgbrvTEgeIDPsQQZz2cT0R1UMMF5td3uC+xLQFOKwfaqZOjP3w/+auTLVZdakAYsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
	b=nm7yuKefyXNP2FnU62ECT6bGEiVIg04F5qlTDPbdy9zzzD0Dy2V4fzRCWL3yP+ER15YI
	 OiZh6PvdDA5XiqZP+i8AP1WOmeSNWK2sclak6qh/7Q0kYZsepZaXlBNmPFzrHJF4rQqzp
	 fE1v5gfxxKJHeao48iOLcP4s2MnyUlmETWHFQ3mGMVDnVyi/SfQ0rq3RAnFxShggRX/u1
	 TPBLd0+Tobm2sqxo+9C9lsCiDKp0kbqaS3n3ak5EsWeLhdJh+sWNMZbVOcWHoA66zvHmm
	 Z0mY/ewBw8IFeSJXs1wvMl1HLiB8qtQYX0d/jvbnf2iwgf1Fqorgd0QrZsI16BxUZKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=batYiHE0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287CA606A320
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 19:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=batYiHE0
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so853e87.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 11:56:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796154981; cv=none;
        d=google.com; s=arc-20260327;
        b=Vy87UD790weU4gQ19B6xP8ZBpGMqm1b1048cAXKuAVH9Jxrdaj77afpTWAJztyOhyf
         w+l2bv2TeHc7OIuLEcWe5mLJcLUntIRQrExosQGOBYJ4obzhclMQh6sXDtaHyHivAbvx
         AHGjLwyMyXSt8DSxipeaTJLuF+a08RtR0pvCdleBiT12QHVQhJMwTp2VX8TUeyCw0T32
         kW1hIWNT5SvO11ploOGWxCDR+MexUGuLDzhLxlANiX8iBRmhQA+t8x1wFiUm3uF4YTdX
         Yr04pXEz8hnRaQQVMWyf0zJ649B2qlm3x9p41F5xq+APAvr79w+eihDsU2PUopOWMzuw
         PQkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        fh=Wgr07qqgDziOrrVWrz75FQJruQaqVwqpMD9glGdRoqs=;
        b=cYtrY6vJIFiG7CMAP2aV6Ic/e3OFojO3iTDZJfVb9MKPzYFcFud59VmhxJhyymIZ1f
         5bchNC+7mf2j8Rhs6VhVKniGaqhXlbEXLcc7DnFgG2HKuuBWeMONAOPy9NRJQjhuR76x
         9e4bS0HoVkkgddEbe2sCC9Bq/35cqtQacux9WyrQZ153NLRhk2lNbWw2vcLJxUBkL/J+
         +RvXnTvMOUVixBrvE6HjdBJ1bjEmiUBqtURIisLqsesYr1xjQET86QwlPZTIe4lzyk3H
         LgcvmO7o1kwjnpr61Kly68vPbvzj/FjjPILjaV4ZGJ/cpDG9riM/XA9ZK6VvrUc8tcM4
         2BVQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796154981; x=1796759781; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=batYiHE0DW7C8nHKw2a2mcZFBHWl8HzSLUptbYeyOibZv2g7zurwaNX5T+YeaGZdZk
         5J72ooE007zMdW8VMVWkwQuQqVhJjC7uBKtbEYokvsuECCXh+yqx+j5sEN1PoddaGeca
         iII1ANNz8maVtQ79MNHpnifr1LYxXBonZnDhmfK3mxdqh4YwFRekfaQVNndD2Kx9xU7r
         umoUww97I3nqxoSO0BQyZMs6BeiXnVNwf0V7+Ki/JV1MnJUgXAnq5EX/rx404uVKkUsx
         OJtbU/F2QIZDn9WW79s5M6rTw6PsxDxncbvoUTXIfx6rMRFnfCDGgkiK6qd7otXcWpLo
         g2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154981; x=1796759781;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsWqJW5sdMd5oypbJgsSJsNC98QVlEiaHBq1M0YmAu8=;
        b=NpShzxXK0XvA/7lZFemLOJ0ggcPT04k3jgaTIVGFPhlQA/EKYR48D/WabiTY4Am2tT
         tUGJp0u7a6k3RoBxfPdMyyAdHUed8rgDVq6fcwaN7m5ru/axpXJPPnLWFyR0tRZYNGu1
         OsvFDgIjuA8EW1HxNLRZiDdwc5PYX0JqpOW7AVoHgh+XkF5ZhLQ9/hx/aHYxgpjv/yAQ
         kriR+pnpWNlHMRP8XmPU1nXgCgGxRR5L8illbfRw7oZN16MU8GaYphwVqYpvzmc2on47
         6YDexgYNYa2Zwiwau7aFYsM/qCfnv5nGRaW+FaXdBG80V505MoZejtnpIRA03C6+7JFz
         0/Ig==
X-Forwarded-Encrypted: i=1; AL+hErGxHLzqiJyLSO997Tdvl5LeCeVtm5mRxaDCYgFjvBxltzbpRV7dyOyo2fwq9+UnZI2SU+7UflI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/y+ejONDITESWtjg2dOx32TaxNcG5j5v4BirR3AbcW3Nj5UCGI
	ZXgswKxrPpjQqytI+SrMHAOTo916dtWGdtDAdggUbrrKn7JqTPi6Oo91FOLUU5z+BQ8tVZY+Gmk
	j8QaFbZTtNRHLC3IPLYgGlP6U1O50mhXBxXRmu3+V
X-Gm-Gg: AZFdTZcLuC0iMFqDMmpabUy+OQZvhomX+bhtgLHcEOrk8w1rm070JyqN+i5GnDAt5Hj
	4LkFHYRkrpZgDk4uHxus9Dl7WvfeOa9BQCCw5RdgBX7pXJ5BcnenD8aKH424kW6TvGHGxPCdu3Z
	gAppqqH6c+tcrTcj+2OtpfQl8HhS2ZO+waU3fu79vXjhEytjdYs0RUZrzdrtY8RAmQt172XfAqv
	Q9x5AM4oKjNCSlxvGOHQeVxfLwfAYnKemwH6TJYFbI+8+S7bx6NXFesCk1VZUPYL9uPWeIMztRD
	hdkZ+gssmBJ2/E4UjWqcDx2SXb+H06hplsmk0l+ruXBo7pZ2MtScz89+q1hh3s9S7vno7wTv6yS
	4Niek7GYfwzM6tcFtYcjRsofS30MEVgCQrRbsrLFKdjJ82P6UP7PPVrXpcySIDbec1KA61FbPuu
	MBGtl75F8bzQ30HWiWtM4dla7u+8M=
X-Received: by 2002:a05:6512:10c7:b0:5bf:f84f:1d74 with SMTP id
 2adb3069b0e04-5c21a27810amr1335124e87.13.1796154980853; Tue, 01 Dec 2026
 11:56:20 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-11-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-11-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Tue, 1 Dec 2026 19:55:44 +0000
X-Gm-Features: Aa3M54rxhl-wAfCekz3Eod4KAow-WGOhx1tmND5NBx7E1Se78A3ggeHjqVhX2QI
Message-ID: <CA+EHjTyCzJigqUuQ2HQ1DEPjFKS1AW3JgRrxXP+u+DHfxueTrg@mail.gmail.com>
Subject: Re: [PATCH v5 10/11] KVM: arm64: CCA: Support runtime faulting of memory
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

On Mon, 30 Nov 2026 14:25:31 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
[...]
>  static inline void kvm_fault_lock(struct kvm *kvm)
>  {
> -        if (is_protected_kvm_enabled())
> +        if (kvm_vm_hyp_is_distrusting(kvm))

Could you move the conversions from is_protected_kvm_enabled() to
kvm_vm_hyp_is_distrusting() into their own patch, with the ptdump one
from patch 11? That would make it easier to see that they don't change
anything for pKVM VMs.

Cheers,
/fuad
