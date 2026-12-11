Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971623;
	b=pQHabW/Fns5pW5GkGpwyluRlvSRkDXQ2gWw06spQEvV3rzBwpYP2PwFcconB0RIwk5Hj
	 UC9aWSTJFFl2MA+aZCSi8GApgSBdWAu7wAQlpJhthJ4kt7A0JAZPL5w0+EmDg1Fho8SRg
	 QDMPno2kfCUI//8ES9V+pyaHks9/1bP8XGFXASsUhntqQRZTpU6Daf/tXTcSmbZWIqw+v
	 AOsF+s4f/dVJtQ66MNEGgKoPqNjHC1M2mM10ZDTMGvKMbXZhRyVwaFCGAnpFwN/WzNESa
	 w/7pVjNAJdmP6djThjBdT5Tw7unkPGGdXThSHl8Fksf2HHoCjSd2of+LF7U8BTYobAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6XFVeZklhUnqZiThW7scZ577A01TadPVxHS8coRyGzc=;
	b=yyNIbP2KAfuwR68PxHFWJ22OFTedcNMbYfXng6M0l89n3TAiXqFvy3HSrEQfUOIovSBW
	 skdrjgL8HlXit2DcbGVOYTiiMpWagwk1u5qQN/aCl2PBD6t05NOBky1or9atsrqhl8rLU
	 CaZ9MaLEIOsoNuCShlsChk7U01byyP8yNfO++XLNtSIY3YW7MF1BDTcgIctQOtxYoPbFv
	 2/zykgn056oJOCag7btML8dK25G+m9SnOy7rFuKV8u+SzoCDVziRkVlP3aLXxAkjtpZl/
	 M2GVjR1lFlVDFK+TtbYSJrt7d+JOms+tVY1BqksMHFeaOtEljpyNNYqInbCe2/gGEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYEZ4XIJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3906F606A327
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 06:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AYEZ4XIJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A08DC1F00A04;
	Fri, 11 Dec 2026 06:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796971622;
	bh=6XFVeZklhUnqZiThW7scZ577A01TadPVxHS8coRyGzc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AYEZ4XIJcpwCLgfJGDwrOhnpZ9erWuoVn41vLveGr3VZf4nwIWPWShCZe76q0Vj5K
	 ELyv2nGAQHujxu4ewREp8dwyBLCoVGHI9wF7lZoVEMGz/Tjwkl4Y4e/85/5NU+irx4
	 XJwRVe7rfr8NRUqkcLcVr5mBLVWrL8Zr7DUSIBdynjRXBQxIn682OCWBZlXTBDx7bW
	 Ia5yR2Ez0Hc3J0UGe2FUT4fRzgxSkX9dwL8sXPuH7RSceJKGWWMHejBTYKX7EIQolq
	 3KsM3qRGR4UhztoNL1916ZpvtrfFsrgczL3yqlsbF51SAP7efMd6hc5PPVi2arxznk
	 TmqTPm7QlGXGw==
Message-ID: <sashiko-outbox-262717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for
 KVM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minhang Zhang" <sesame_h@qq.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-1-a0e7d79a6ac0@qq.com>
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
 <20261211-kvmarm-resend-v2-20261208-v4-1-a0e7d79a6ac0@qq.com>
Content-Type: text/plain; charset=utf-8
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
Date: Fri, 11 Dec 2026 06:47:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailer for commit 558daf693e0c
--

commit ef50681e83ee2de2affa01edf7bb785bc2801246
Author: Marc Zyngier <maz@kernel.org>

> KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support
>
> When running on HW that supports FEAT_RAS without in-kernel support for
> it, we end-up in the weird situation where some registers need to be
> trapped because the guest cannot be shown any of the FEAT_RAS registers,
> but the kernel doesn't know how to do that since CONFIG_ARM64_RAS_EXTN
> is not selected. Bad emulation and side channels follow.
>
> Rather than going after each and every register and complicate the code
> to deal with this nonsense, mandate CONFIG_ARM64_RAS_EXTN when KVM is
> enabled. Snowflakes that can't stomach the added kernel code can disable
> KVM altogether, and I get some peace of mind.
>
> Reported-by: Minhang Zhang <zhangminhang@kylinos.cn>
> Signed-off-by: Marc Zyngier <maz@kernel.org>
> Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
> Cc: stable@vger.kernel.org

[Severity: Low]
This fixes untrapped FEAT_RAS error record registers when
CONFIG_ARM64_RAS_EXTN is disabled, introduced when HCR_TEA and HCR_TERR
trapping was gated on ARM64_HAS_RAS_EXTN without selecting
CONFIG_ARM64_RAS_EXTN.  Should this include:

  Fixes: 558daf693e0c ("KVM: arm64: Emulate RAS error registers and set HCR=
_EL2's TERR & TEA")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-kvmarm-res=
end-v2-20261208-v4-0-a0e7d79a6ac0@qq.com?part=3D1
