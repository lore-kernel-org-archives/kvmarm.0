Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022518;
	b=zn9N0b/B4xNanWOYp5vauGhFQ+bQsajB2g/FJuB+eky8rDwiG2HP+oKZiC589+KcTX25
	 jsKqV7tjzm5enh2hu6tRANH3ILt9IoeXWchmm7QXP6EuoM9+G0y1frOmmPiHuzFYJLoab
	 edqkSEYa4mGzQdzuZUASJhowgCePO+1iD8L7GyXybpA2MEwSDDFfpzHAOUQqNHx6Aym5F
	 yJ5vYi+zbzaqZeF/+mLZBvScx2GG4HXX+y0WVeXdIxo+COZPUwdk2XbmGGm+ukp0m85uq
	 KUt+FrnkFwll6L4H1E3nQagvSA0P3EFw5PIhg1gLr4avtKA3npNWALkLaxK27LSAsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022518;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=hItllrAXQEE0X+jJE63Rz98v5ZZXQ69yj58rtm1RYIs=;
	b=lOMf40ywO5CvzCA2bSH1jdN92f52kMhflNVqAJaepSYpkDQAGvwKcHQ4T/4D7scqmNyX
	 uaYJLAzk6IAoLrvYXl4P0Td0+V8bRM3m4aL7IoxMkF3M06Ra18ytuAAr1slfVYvxdAQIq
	 yvSoFiSbKfwtgwusoJOipfaAiblWi4JKW2DjCfbBSspnP+L+54pht/f+a3J1pmqCZ9esm
	 gzN9CQM6i0D388SuZtbz62DwBJDCIzJD45sePDkVcTziFHY9rID76EJL04jepxmrXKmIQ
	 0ZIb+jzwe7Ps7uj9vIq+GdqO8szg6xGfPACxcbo2h4+G2PrGmNH7953mx2gsA8PLRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p1PABhWT;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1911606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1911606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p1PABhWT
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=xdKyZ9pYV782iiPfY71WYhGPcS5GVLkxhCWBAt6r3aI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796022515; v=1; x=1796627315;
 b=p1PABhWTQ3WLboStzHAuuFw8F9DaSSo9kwjFJVTAYpPA8e8FitmCfhzJUd2a5bXc5TFKIeMh
 KAWs9PNhIoP9CXakVIAzWd1pvdZOhyBNdHHOf6iqzlpddMVa77rC8A0P8ZHOroqiSGvGVxmp64m
 BbPKyqtL0sUe4j2ijVoSfl9I=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 110529ab6bd1ce05;
	Mon, 30 Nov 2026 07:08:34 +0000
X-Mizu-Trace-ID: 110529ab6bd1ce05
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so53263e87.1
        for <kvmarm@lists.linux.dev>; Sun, 29 Nov 2026 23:08:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpTXVc5cO4ZoPMQm/AdxLtCjn7i8pLrT/sOu3oQpRKKYce72aqORbQX4RFQlf/IIiurJR3oUw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+EL0r1HMwXA/NY8rtY7CaVkbGvsEJGg7kNAX5LCUl8JLv4dAOW
	RkKPPzU14gmydtuIb//vHbW26WkiNfRPZoU4/B087AEcyo5pDvbqMoh6ixZmDI27GRKyd/QF8IF
	1aIJJ3mYr2WKxwFfh1FwdwCais/zvFKOUGzqmgbNF
X-Received: by 2002:a05:6512:1193:b0:5bf:c3e1:532b with SMTP id
 2adb3069b0e04-5c21a1cf468mr954597e87.5.1796022512922; Sun, 29 Nov 2026
 23:08:32 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
In-Reply-To: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 07:07:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzx_3Mn3KFpfcQp+qW5D3JbO=wYBFEQYuVMs=m_Ycamvw@mail.gmail.com>
X-Gm-Features: Aa3M54ryx91WOXquUeKLGvZKV0g9NYUQ3ImgT8IQK3MXcM8rhJyzxnO3_y6OtlE
Message-ID: <CA+EHjTzx_3Mn3KFpfcQp+qW5D3JbO=wYBFEQYuVMs=m_Ycamvw@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
To: Mark Brown <broonie@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 21:38, Mark Brown <broonie@kernel.org> wrote:
>
> A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
> local emulation.  The descriptor for it uses access_vm_reg(), which
> is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
> for a read.
>
> Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
> a straightforward read path.  For the write path this drops the use of
> kvm_toggle_cache() which checks if cache flushes or disabling of
> HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
> so a write to it cannot trigger a flush.  If the caches were already on
> we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
> present on systems with FEAT_S2FWB this should not occur, but in any
> case it would be a performance rather than correctness issue.
>
> Fixes: 81fbef164766 ("KVM: arm64: Wire up SCTLR2_ELx sysreg descriptors")
> Signed-off-by: Mark Brown <broonie@kernel.org>
> Cc: stable@vger.kernel.org


Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
