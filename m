Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902259;
	b=e/KRPDhwEJwzVZgbgSMNJ2HqIROvW7SPO+siAtDReQx3a8NU+Fkla/40kEzhQtzKdnbo
	 QZt6ukv0GeQ8/EIFh7NKYPnczgFZxz8C4lNqEaxmiEczJoNmaPValbT/FgaA/i9MdfIb8
	 zTKV3b17Ka/6AABr6F8gN2QigahdspCRrKGa6dFN1PxtmnWGFJcejkAwamYPryQYbN6Ll
	 qEKnzbHyk1WNyaWutsVpbbPX2H+Ed1cObQ4yP8bfdMxg1E0dFvO6IcqEopZ+9GsH362Eh
	 l/nuo3LSPGMfP3MEMF42qQ/xGS3MuhNUaJ4Sk5mPVhfsQmUc1nQuo4X4V2iEEmndAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5ABti3xLHM+Dj01Jv4XClNnuMzSK21OxFRiTzgkR/AU=;
	b=JTqOVCw2xYC6CcfHHO7sfOTR2HlM0F7m1UpK40v8iIjhrGv8sd5MZysNStGmyVPB7rfD
	 7hmdwIg5LATRgnOwvrh5ly1voq7m556k66XkYZosqC21CqZ2rZHuT1lhb1LfC86x92HhT
	 HlulLAbLA3pT3QkbyVUn3dVPNX8uyxSWrYH+rrcqHn//qkzKqZyrWUk3DRygBCA5J5znM
	 OSUSbqocxrrYXfUJ8trelhVL/jGf4M+BTIIXGZGhhWXBK/5JqDuOdGdKv5tacb3Z+Isyv
	 WmxKo23YL0PTlM/LBYPcuBafEVEAyW4aNvac7RWD9amqA7SfKKGZPxyNK90F2x2PAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLzYuZ1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137B3606A31D;
	Thu, 10 Dec 2026 11:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLzYuZ1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10251F00936;
	Thu, 10 Dec 2026 11:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902258;
	bh=5ABti3xLHM+Dj01Jv4XClNnuMzSK21OxFRiTzgkR/AU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DLzYuZ1KUV8kn2Egud27lxbsNd9efyqn8GhZ58bMdtUkLL6Vw1NfdPSkBSySW7CsO
	 dVNqBSRfMqICFTyHTSJ8gokNEWdS3XD8fkQhucElrfG88rdvgnVoguutAJ0f+WElct
	 bRx92963WulTU4HRmEBdWPRaIv/NwHTKXxnaLAlbnIJL6ABMI0WujvulhPglFXI5ie
	 3iuHDzoyKTVas5/vBBAscirJA2CkNrpJRYh+ogeSTnxAg7K/vGmuBkHgG6BdVBfKrW
	 EOeM1R2BoDuGZNI8c/7eTqkvGanotK5cpr8xXLlWjVaynCbrsHWpHa/BgAUld1Hjrc
	 1e6qsiiytMtMg==
Message-ID: <sashiko-outbox-260911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/11] KVM: arm64: Select protected VM behaviour by
 VM flavour
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Price" <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261210110722.31693-10-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
 <20261210110722.31693-10-steven.price@arm.com>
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
Date: Thu, 10 Dec 2026 11:30:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: KVM_CAP_PRE_FAULT_MEMORY still advertised for Realm
  VMs
--

commit c403737a615a88d04b4a89959059e901a4bd85ae
Author: Steven Price <steven.price@arm.com>

KVM: arm64: Select protected VM behaviour by VM flavour

This commit switches the stage-2 fault lock, fault memcache topup, pre-fault
policy, and stage-2 ptdump visibility checks from is_protected_kvm_enabled()
to kvm_vm_hyp_is_distrusting() to prepare for Realm VMs.  It also moves
kvm_vm_hyp_is_distrusting() outside the __KVM_NVHE_HYPERVISOR__ guard.

[ ... ]

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 8a34579485cb1..9356683074483 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c

[ ... ]

> @@ -3136,7 +3136,7 @@ pre_fault_bytes_consumed(gpa_t gpa, unsigned long g=
ranule_size,
> =20
>  int kvm_arch_pre_fault_allowed(struct kvm_vcpu *vcpu)
>  {
> -	if (is_protected_kvm_enabled())
> +	if (kvm_vm_hyp_is_distrusting(vcpu->kvm))
>  		return -EOPNOTSUPP;
>  	if (!kvm_vcpu_initialized(vcpu))
>  		return -ENOEXEC;

[Severity: Low]
Should kvm_vm_ioctl_check_extension() also stop advertising
KVM_CAP_PRE_FAULT_MEMORY for VMs where kvm_vm_hyp_is_distrusting() is true?

Previously, kvm_pkvm_ext_allowed() hid KVM_CAP_PRE_FAULT_MEMORY whenever
is_protected_kvm_enabled() was true, matching the old check here.  For Realm
VMs, is_protected_kvm_enabled() is false, so a per-VM KVM_CHECK_EXTENSION
query still returns 1 even though KVM_PRE_FAULT_MEMORY fails with -EOPNOTSU=
PP.

Returning !kvm || !kvm_vm_hyp_is_distrusting(kvm) for KVM_CAP_PRE_FAULT_MEM=
ORY
in kvm_vm_ioctl_check_extension() would keep capability advertisement in sy=
nc
with kvm_arch_pre_fault_allowed().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210110722.3169=
3-1-steven.price@arm.com?part=3D9
