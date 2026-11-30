Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064776;
	b=nXAkwpC1R2M6K03vJgSMuDqwQrPf8gAAL0jr/NA65fbVwLMiXRvfLLYMYBKyHfUmHNeg
	 PNvXUC6E5Q0Z5WBo8sHgNEjwpKiro594CBhDAtt1XMrQ7xg4Sc5xBKKiU9WuX+DXkJuVC
	 OcpkTYRGJS8qURJy7D5VWMQE7BpbrXKwRaWuISLEqCpmNNOcJMHByncX5pNEE/Q+bShXn
	 79feiaC0Ey1fHRTzFrI0XZOyMJKO81hpm5EWxnGjkMxm1gYG92qUrCDvwFd4Fn94BS+yn
	 uoOHT38Hjan9x07wDbH59udFwrINKf96C3gX6I89DIjnzFiq/iAJRrLC4geQC57kNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064776;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TgaFMloBuPSjNF85thzFEhzl5fjy71xGMnMfj1+YwAI=;
	b=AvVKcvR/sP2pnmntvKBPeK5VJdCeQNjqKm9sfFye1OXSRDzEf1FaYXz1U+FMZBK2GNiI
	 812zD157UXIuVH4v8bYD3OPYMBkk3WL3/9+f67pyEHqPUiCArFk9DHd13NT0+ZE4sqVOF
	 xlM4x+IaBYnI08Xk7Ga0luhXMDPrcgM4sp/c7v/+37xTBQQIKZcoOz881m8Rdgx5mlP0G
	 yBRmQI47MqMpC6ooOzYJTH4ELSi9JrOOs2Qw7QwEvp9yRVVIBVfBnEtjqvn6MQMv4Q6cj
	 /s1jhMeq9XgtpizMYm9Mn5ealzxbVAoVAdPyHaJ4N3yoHUtRs7H9yyRzaI1whdokrqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j5wKxWBc;
	arc=none smtp.remote-ip=95.215.58.202
Received: from mta1.migadu.com (out-202.mta1.migadu.com [95.215.58.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D120606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 18:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D120606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j5wKxWBc
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7oY9m/3c+3q8hqeL6SJJlEn7rsv6yaxXfNSj/3yZEsI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796064773; v=1; x=1796669573;
 b=j5wKxWBc3IIRCrie/Ri5EtC/+cpaCU8th9LGmjhamqo5tM29tHD6AEMf/MFRhsXM0uu+SZX2
 BtGutiQEipLTZEw3avxbYtqjbc1M079J7ZVMeSTBfxbLWl5TsvETi8VXpMzq7u3Z3I8uj257KmR
 EEKpqg7QxX0u32a4268Rqu14=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e90db429aee83a54;
	Mon, 30 Nov 2026 18:52:53 +0000
X-Mizu-Trace-ID: e90db429aee83a54
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso61615e87.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 10:52:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGwujhcoN3xCa1DPXG1fGCwW4hsh7zjA6SUwQGciEhM8C4sSDwqxqn8AkGstxPDB6mBwOwSWtQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ljS8Qs4qz6UmaRIqf5UEV5zaj9jwJ32Wc3B5ekYA41c1wE7aL
	kmy8oYEM9Fqdc0+y5YMwlbThFOOJLvTT0BR8DkBAQhnGQQNg/qoGijkYG0pvXT2WY+Uct117lzH
	d1m0sMxEYSFWzCfGorkazKxqI09S2emKANLHFq+OO
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1133154e87.5.1796064771048; Mon, 30 Nov 2026
 10:52:51 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com> <20261130155710.2371874-2-vdonnefort@google.com>
In-Reply-To: <20261130155710.2371874-2-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 18:52:14 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyLhgRx_akZHdDTbxbF5xPwR24nZhEUW4Dyegttf7haHg@mail.gmail.com>
X-Gm-Features: Aa3M54qXJu_3xh_ZxCyCWV4-8BAPfclXqiPiugi84dBrGAzRnC8LeaXWn0sm6us
Message-ID: <CA+EHjTyLhgRx_akZHdDTbxbF5xPwR24nZhEUW4Dyegttf7haHg@mail.gmail.com>
Subject: Re: [PATCH v5 01/25] KVM: arm64: Prefault host stage-2 entries on
 block split
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com, Keir Fraser <keirf@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Mon, 30 Nov 2026 15:56:45 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
[...]
> +static void stage2_map_prefault_idmap(const struct kvm_pgtable_visit_ctx *ctx, kvm_pte_t *ptep)
> +{
[...]
> +        /*
> +         * Shared walks not supported: cannot rollback refcounts on break
> +         * failure.
> +         */
> +        if (counted && WARN_ON_ONCE(kvm_pgtable_walk_shared(ctx)))
> +                return;

Could this return an error, rather than WARN_ON_ONCE()?
stage2_map_walk_leaf() already frees the new table when the break
fails, and could do the same here.

Cheers,
/fuad
