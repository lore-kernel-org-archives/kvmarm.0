Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584403;
	b=F89sYSCes1B+/LnwZ5srgQ3me79jZs9e31ZXZXajMNg8CNSjamY1xZnBX/CtVb3gaY6B
	 yzaZ2FVTGJhl2OrK6ZsekJWIJ7UhuSvFhilHpWs2Bwa7RaNHSkY89ZmkOEoLlAITl0BqQ
	 KYv6NI99yKUnE/JbXLGsnNgp56YcolHZlfrczKsW0YODHY6w5eIihYFQMD8RepMHNRD7/
	 UmlF0g0vHBGvlykQ2/iRbzujxk2uEOkwkb2gNEPNaseWy1F2RL8XhdxTLHzHyv/YF2wSt
	 etljp/LOoYejXCGmjGHUULs5/ezfbAB8fvcy3q7uJMsKXmRVKsPiQtIOi4ETwnnW2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584403;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W3icOixQJ2oiv1Yiu7EEBsWEEEas8vcXTg1u7D42AvY=;
	b=pWeyZdiV0Bu4hEgqE2x7KuSjclkdvxjTHyCR01kA5/Ec2o3faFnzkYDPmjPWMpqe1aUA
	 dSXspw7fV2pncHvIKIdj63UWXTozEQOpj3Miqn1dpmbrba5BzlOa9rrWSukmTTWGyTAlh
	 I5i5dbag/9eZBeXjK36VcJ61XPhVm4gxN7YcOVXZdxHKJv9MVoLnw18alD0UTH1r6sHs3
	 FPqYmbcDboNb3f8xF7zTaP7IiBGXchHYLFc6CIAJHxm/8qH/zpCV+tcr7dD4HCSOarBx6
	 ho3okC6bfWOll2CgeCWGWpmT6pLOIyXcc6pUmm60dioQGj62r2wEWuhYcf3cmanLpJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9wcBE83;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4533606A332
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 09:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9wcBE83
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406151F000DB;
	Fri, 18 Dec 2026 09:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584403;
	bh=W3icOixQJ2oiv1Yiu7EEBsWEEEas8vcXTg1u7D42AvY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g9wcBE833j8MpRlbBAvBXYQhMjmq+qbeyZ20Pwn5kl5npsSvNJbh52aFMaU6HjMQo
	 PnnHMSHF3SVX2BBlw/5f88ffUtS1AM9EXRZRFmApXu4kQTmSbtQiUGfkL8iC76GTGR
	 Y6ujZUBG2QcLrSOynUBaFmfqBApktWNzMj5DxSZG09yIY2omeRFwvjI9aEn7EvI1Ev
	 T3pGM3JzhLDPxQzY6RL8vpc01Q22sbA7r94BiSNzZj83mphLu6Mk+I0VZsnTnhIvY2
	 rQsvOLIJYlCg0EORMEmy6By9xHtU+8zGaFZAMWA08zgPqlPcLH2hncW+wFRUagvsHi
	 eHRbmO6RWJH4A==
Message-ID: <sashiko-outbox-277083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/11] KVM: arm64: Mask EL2-reserved bits on guest
 bitmap reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Upton" <oupton@kernel.org>, kvmarm@lists.linux.dev
Cc: "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261218084411.1798759-3-oupton@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-3-oupton@kernel.org>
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
Date: Fri, 18 Dec 2026 09:00:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: commit message contradicts get_pmreg() and
  set_pmreg() masking
--

commit 2ef5579953905ebd8f51a72d1a5170e6f905bbb2
Author: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>

KVM: arm64: Mask EL2-reserved bits on guest bitmap reads

This commit masks guest reads in access_pmcnten(), access_pminten(), and
access_pmovs() with kvm_pmu_accessible_counter_mask() so EL2-reserved count=
er
bits read as zero.

> Apply the accessible counter mask to reads in all three handlers,
> covering both SET and CLR aliases. Leave the stored state and userspace
> migration accesses unchanged so EL2-reserved bits remain preserved.

[Severity: Low]
Is this accurate about userspace migration accesses preserving EL2-reserved
bits?

At this commit, get_pmreg() and set_pmreg() in arch/arm64/kvm/sys_regs.c
still mask with kvm_pmu_accessible_counter_mask(), dropping EL2-reserved
bits whenever a nested vCPU is stopped outside EL2.

This is only fixed later in the series by commit "KVM: arm64: Keep
implemented counter mask EL-independent" and commit "KVM: arm64: PMU:
Preserve EL2 bitmap state during migration".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218084411.1798=
759-1-oupton@kernel.org?part=3D2
