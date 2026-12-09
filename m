Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828011;
	b=5C2FX24hWF7/V4Nq93PvZ4bfvmw9cVu6fUz4wqA8ipSryn1WoA41LK0ql4jDAXaCJENk
	 mp/Y0/Mq/vTqAoZh3xwP88qD5HHn9z1T50/0XhT30zA26/6A+TEZBCpRNxy2rYD5nZlfm
	 T0UFmvW6VK+tkzEjUn9rQryV2NOgkf6KfMO88Gmcr6BcJ0G5Z7J155674KQ9tMuY9Ivb6
	 GjtVZgerw/mQ7aAVgb4h6AcgLBDe3OjBNq+jhHKoOx9BW5J/vHjcSCwWvqONSUC1Xo6wh
	 s0mobA2Uo+zn8N1ZDgir6dTvzQbeHmELmuNzyNONQWLA35Ppu6Ml8pvi3FqmlVsumRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828011;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
	b=TNBjAg/wlS5B2Y3Cds6HDU7FUJ0tkir0GvLAJ2kHbvFlisf6eR5ulE9Reokw9BHilPXl
	 aKPX9/zD7AY4CRm8h7Ya0odcN2hDNzvNEJc2+no+QWMkuHDkGwjJJXt9/t36rA6pVM3s5
	 Lbiz98YS1fSkToFBWkuuGGn8WYa3j07b82kMhoB/KlNcsde160EgPL0Ji0MvuA43R04XZ
	 rZO17raFSZBBhgCBu1wtrQt608bM22eG2nxKPUMtarzrSayxx3xF6qs7Y0pWfJV3BTXRq
	 iiqfoooKr65ETM/Tt20tlOuemUkgWHb3y8EKgZSAyAj8W/rOB2BO5ooF5qFXSraqq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HTTDcqDv;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94464606B539
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 14:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94464606B539
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HTTDcqDv
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=0Ro3VAXec/a/pbycHT0fToOAlhVOsDjNIjxsK6x7Do0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796828007; v=1; x=1797432807;
 b=HTTDcqDvXukQIZWxU4VXq9k6kcfTv8cjpjaAgiNcpoEyaIvPWgDBTpoz6/+jYJd60QxbDkBp
 pWqolgXq5/JeDBELrwTzLKK7p6m5nIyLjhNICzRNuVTtVwtC56Qcu93cdXEsFopLDBpfD/w1vgl
 8hfQexhufhcfudqzWeWdGeIM=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 058b8f365096d572;
	Wed, 09 Dec 2026 14:53:27 +0000
X-Mizu-Trace-ID: 058b8f365096d572
X-Migadu-Flow: FLOW_OUT
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so13060a12.0
        for <kvmarm@lists.linux.dev>; Wed, 09 Dec 2026 06:53:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeU1zXerSBvoH46DsCFR+Tfa+HtjOP7+ttq8H7W+ha3u583slWUPXFiwlXMwcdiJJUa/95EWY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHNVsMtsp1wocSw9YzG+hruJSeDGB0SS/fCtJVsOgVU+A/MlCvZ
	iMgWsm5GgA7/oqMVoyCrUrTimQW/rk60e856Zw2Wly7gKR8sqG318GoBS8Su/NztCvJhSnBLLla
	TEOAYGUzWc6xmiC1m7mPF4KfQsdbVwa0GQBPOxsgC
X-Received: by 2002:a05:6402:23c3:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6beed037b27mr45821a12.2.1796828005496; Wed, 09 Dec 2026
 06:53:25 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260928152507.2116110-1-fuad.tabba@linux.dev>
 <20260928152507.2116110-3-fuad.tabba@linux.dev> <axlmAlb8ILqZKDph@gremlin>
In-Reply-To: <axlmAlb8ILqZKDph@gremlin>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 9 Dec 2026 14:52:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
X-Gm-Features: Aa3M54qgXjQcVNAtotTtPZ4YAQCe7LBzmv6_zN4oN1EoiE3llxn1LVy0z4IPU7g
Message-ID: <CA+EHjTwRxpe_8dWhuLfrGWf2Q3s1Yn12Bx8ZKgTd3fLk8F3MgQ@mail.gmail.com>
Subject: Re: [PATCH v1 02/10] KVM: arm64: nv: Don't WARN on an invalid VTCR_EL2
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Jing Zhang <jingzhangos@google.com>, Karl Mehltretter <kmehltretter@gmail.com>, kvm@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lorenzo,

On Wed, 09 Dec 2026 14:40:56 +0000, "Lorenzo Stoakes (ARM)"
<ljs@kernel.org> wrote:
[...]
> I think Mark said he wanted you to split this up, but since this is easily
> repro, could you possibly prioritise this one and send it out separately as
> a single fixup at least to address this since it's quite easily repro?
>
> Feel free to add:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
> To it.

Thanks a lot for testing this and for the review. I'll send this patch
on its own soon, and the rest of the series in the next cycle.

Cheers,
/fuad
