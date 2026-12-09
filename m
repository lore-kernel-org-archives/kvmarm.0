Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838054;
	b=fcbFfsuoiAn9D6+8cJ3HuGXjbm+8R2r4zO96PmW8M7nL44iz67jlzgTvWiRU1BWC9Cnh
	 oMhaz8q58zCVb8mjStwTJUm6zcyKTDtG8ShFFVrEMcI/qAO5iysmDaeRcaAte6jLNbFgG
	 Qxq+9FqC0Owjo3tOYoGO5JQuiLnBgYWPwEQZN3D6xlyAVjXagxabVnkUaWpGE8cpu0GJ3
	 lvaauJiVihvjzr1Z0XLWml6sHnMagLkMKyQBzRzysnq3NxniNsTJsfFGI9aVWpOFaadR7
	 Zusbkvq72IgiGWmnInmkqR7wVPTCWxoiTd2wLnTl3KOMO26YASyrC58x5TcKpn8E03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WUrW1AJENAhMg6bji3qWH/dLzlL9OCFaJvyT/Vj92zU=;
	b=MVqcYA0BawCmmGk9WBf+wWEgmd8qcVAsggTynh5VoUnzyRFGkGsEiFc83c+rL0ctIuT4
	 SFvupiiMQ7t32HATIFtolNgZytNH1J/CpryfOfYIRTqPwiE3t2JdjUfsrZNofb0gju35y
	 QsH6NiXpFjZ4PvHjtPKJK1Asvu3sAqWodFWmvWO14Nl3PpQZMCFPSqoSXcDz6IMYboLHf
	 UXPzbiLlbD26fMYHrz3RuFV9dAaPPqsH3tFm891MEbUmsK5hbYnXg9gwn7M5pSsqTz6ni
	 7Ix5FVS3Hxe2KQhNj5c2TrPFzaMTMJtHgmhV9O/0x8BXO/Bf+g3UBaJx8Gcw6WPojyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3393RsB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31A0606A31D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 17:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3393RsB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F099F1F0092B;
	Wed,  9 Dec 2026 17:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838054;
	bh=WUrW1AJENAhMg6bji3qWH/dLzlL9OCFaJvyT/Vj92zU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3393RsBldVh6nX4vfdEjdTcQw+oX5sBQllXJUto+Q4v1AsqOUjNsh/N/F5X6vU/a
	 LyqbUQ2v7XK5eYZ/XQjGrTbIHhdi3ls9TGo+zJl5sCpT+7AMR60Xtuqx3K8htP3EZY
	 0UVp7qhDM0BxmqL1TnmcXGVFFEaXOIxTDnKJaqCF8OYLeipJxShcrQ8r3LxZ3pt2hG
	 /DRa2p5szzjBBT1GR2oGh+C6po4B/4u/XCchuSPwiR3tADkRR6wt1A/YN2H3qDGWtY
	 Qm9/tnvx0dsmiFquIRNXFv7ucugnNijXREtDtnE2azCW5nRCGHNssPq41bA2DPjlRC
	 mmdVx8Hlo+yMg==
Message-ID: <sashiko-outbox-259306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/1] KVM: arm64: nv: TLBI shadow stage2 after
 write-protection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leonardo Bras" <leo.bras@arm.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261209172720.3677984-2-leo.bras@arm.com>
References: <20261209172720.3677984-2-leo.bras@arm.com>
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
Date: Wed, 09 Dec 2026 17:40:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] KVM: arm64: unbatched broadcast TLBI storm in
  kvm_nested_s2_wp()
--

commit b65025529d47b35e0202bcfc97fdb62166919d47
Author: Leonardo Bras <leo.bras@arm.com>

KVM: arm64: nv: TLBI shadow stage2 after write-protection

This commit calls __kvm_tlb_flush_vmid() for each valid shadow stage-2 MMU
in kvm_nested_s2_wp() after write-protecting its mappings.

> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 4d83281a7a28b..5c7c3b4fc6ecd 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -1371,8 +1371,10 @@ void kvm_nested_s2_wp(struct kvm *kvm)
>  	for (i =3D 0; i < kvm->arch.nested_mmus_size; i++) {
>  		struct kvm_s2_mmu *mmu =3D kvm->arch.nested_mmus[i];
> =20
> -		if (kvm_s2_mmu_valid(mmu))
> +		if (kvm_s2_mmu_valid(mmu)) {
>  			kvm_stage2_wp_range(mmu, 0, kvm_phys_size(mmu));
> +			__kvm_tlb_flush_vmid(mmu);
> +		}
>  	}

[Severity: Medium]
Can calling __kvm_tlb_flush_vmid() inside kvm_nested_s2_wp() cause an
unbatched broadcast TLB shootdown storm during dirty logging?

kvm_clear_dirty_log_protect() calls
kvm_arch_mmu_enable_log_dirty_pt_masked() -> kvm_nested_s2_wp() once per
non-zero 64-page bitmap word while holding kvm->mmu_lock for write, deferri=
ng
the remote TLB flush until after unlocking.

Each __kvm_tlb_flush_vmid() disables local IRQs and broadcasts a synchronous
vmalls12e1is invalidation for every valid shadow MMU.  Over many dirty word=
s,
this repeatedly wipes L2 TLBs while holding kvm->mmu_lock for write, starvi=
ng
concurrent vCPU faults and hurting L2 throughput and migration convergence.

Meanwhile, kvm_vm_flush_remote_tlbs() and kvm_vm_flush_remote_tlbs_range()
only flush &kvm->arch.mmu.  Flushing the shadow stage-2 MMUs in the remote =
TLB
flush path outside kvm->mmu_lock would batch the invalidations and keep tho=
se
helpers complete for nested VMs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209172720.3677=
984-2-leo.bras@arm.com?part=3D1
