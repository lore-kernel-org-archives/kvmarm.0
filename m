Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244011;
	b=1yRBk2REyRO6GmCt5x55iHy9YFXpSFKYRxWobaKNj8PmfzXloLSsR4U4ksdsDcZJdDQp
	 IzdK1gxXKlBs+7NixLMBDKuxQ6HyR+LNjxWupLF9DyzS8N16ll5mjF79k2rrcqI2jJYLV
	 vAFUuHQiCcLkaxCJVxRHQHENsng4Sm4WmknoZUyeIKn1Vd4AV2k0NOuTq0CjFM/Vn+DH7
	 lYUZCw+unVhpDbe0L7Dw4rZO1tlFWzIqPo7qPujy7fQux1mBGW9ZrjsNeyndo2I+7aYg8
	 RCec+Yq7e99RMap+ctmZTgfeIyURzncUQTnCMKgUPC3AF7ndNDKRgBjUbuoPUYmqNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244011;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=kNfvYxlvX0GAzNHIxx3og5vnM7kamIzf7EKEBXCCmNY=;
	b=Uzi/ksUh98m5ySiZvVz2Euxkp+cEkmCpQl4ebFrtV8Y57j5xLaMQt7WvYW4aCA4JPaV2
	 877IwD+l34Y/A334i7WK+LQxypWyLbpWJWn0+QUDoMtvytDlxFPm+W5RF6ZF2Qc+mTE9j
	 rdFW/5LTa0jauSB80thpkZJQbyfos3f5svjfxk8fevTjM64J41m2OOYUSH93GpaUB4jup
	 5sY9Cuv7Vi+23URM+HEdnY4aiUX9RbL+lZ0EGaRCvAnhYHHQmLCd/nxiomkuwmqdymlow
	 Z5BSv1x2yZ72LM9LvMsuPudUFeLAMxOTIxKyRW0+DEC+6C2b5opANre7BWdMo+Fiwvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jKeViyJY;
	arc=none smtp.remote-ip=91.218.175.198
Received: from mta0.migadu.com (out-198.mta0.migadu.com [91.218.175.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C447606A680
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 10:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C447606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jKeViyJY
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/xkTYsbPA3O/7YH58l+Em6aPPSCid+9EQmp3AaBeCGI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244008; v=1; x=1797848808;
 b=jKeViyJYF8EYaPJW9BtpJcNGvWebgUGV6y6+mzOE92bs/1SvAfHTZzfmVHgPlyPKq7uD9p2a
 i1LATrBjb1BbE+SgNgWJGHqTpl01sXk/W05ZkwjYzvBkQuDY660E9XmXGfP+AGJkIRrt0A+ajWB
 SGeu49p11jL9NBm//KvcPx+M=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 69403d1f98b3c156;
	Mon, 14 Dec 2026 10:26:48 +0000
X-Mizu-Trace-ID: 69403d1f98b3c156
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso9554e87.1
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 02:26:44 -0800 (PST)
X-Gm-Message-State: AB4q+uG+YfRLM9oCSgcytaGDIVS5c9GvtiOEz74lnK3JS7XbCoWTxqae
	fG9dqjqeS3nHehDU3XQt9pxP4ob/5eECobCZ5d9VjrK8uyWjQJ7AI+9a0OVYXkSo2Hjgr7C7rGO
	XmHe3/RXMuxqbC/qLsYO6fiiu/RFJ64mShfCPOVVl
X-Received: by 2002:a05:6512:2245:b0:5c5:f3b:a883 with SMTP id
 2adb3069b0e04-5c511bd15c2mr128766e87.7.1797244003314; Mon, 14 Dec 2026
 02:26:43 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-17-fuad.tabba@linux.dev> <sashiko-outbox-268246@kernel.org>
In-Reply-To: <sashiko-outbox-268246@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:26:07 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy3csOr5wEpGXP8bYjkPYX1w2-EqwsnZwytmj5afkMscQ@mail.gmail.com>
X-Gm-Features: Aa3M54qQ20TVRCa17cPlP6Gi_HXqWKWd9_BErkeaQ2mjjdVWXnBf6GA8cCDR8T0
Message-ID: <CA+EHjTy3csOr5wEpGXP8bYjkPYX1w2-EqwsnZwytmj5afkMscQ@mail.gmail.com>
Subject: Re: [PATCH v4 16/18] KVM: arm64: selftests: Add pkvm_exceptions debug
 and SError test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:57, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: off-by-one step guard in ss_handler()
[...]
> [Severity: Low]
> Is the ss_idx <= NR_STEPS check in ss_handler() off by one?
>
> The three stepped instructions populate ss_addr[0..2], leaving ss_idx at
> NR_STEPS (3).  Allowing ss_idx <= NR_STEPS lets a spurious fourth step past
> msr daifset, #8 write to ss_addr[3] without failing, and guest_single_step()
> never checks ss_idx == NR_STEPS, so that extra step goes undetected.

No, QEMU takes a fourth step exception after msr daifset, #8.
debug-exceptions.c has the same check.

Cheers,
/fuad
