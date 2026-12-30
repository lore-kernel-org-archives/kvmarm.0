Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624151;
	b=Pw0gzNbCY2grcnrCywManG6LHnmVyIBIxmLqnrxGmJ8R7QSi/tBIP+8J0lNzAvPUTwi0
	 uAm74mL0/j/OWAByWHl+BbS9yZGVGVLjtYDahwPQGlI+cy4ufqPzlAiSZCTB4RI3zZJ24
	 ASabblzNn0qv57/PcmmFWo5mDLhANP1YKm5xr3nbtZkgx5Ta7QVE71FB+H154d8uVsqQv
	 AESy/bOlrJAQKwv4F2V2GncBYYnwS2Xg0QYQw89BdskRabAFA/zov1gQTmZvjb8AfSUB3
	 zwGJSEuj5YCeriGL1ljYE0F1tNfrmj33WyeioY9pyuB8knR9oX/xUH2OX/UAMQeJ2pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624151;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XMia+T/pTxmDgodKqvl0fHKnW3Ave+r5qlkG0fAD7P0=;
	b=CJu2dqn2iZfsl+z9H5dhR19kSkOlw7+xl/oEDdVQbjxiv5LLaEusLw/Nl3KEdyzkbrse
	 fa2n+EJXlP7e6flWE+QU8c3z7FscRtGpvKei++DcI5pret/HMhnLqdVx9jWueTpnpJ5kx
	 3XwOctm+1xFAP45rbwlxQ4RM9nv6EF+hVURiGSTPqxwcNjM09t2z0RoJy4azw1+XegB9F
	 eB3X3ucCDWsDXaAUGGSckOrH86fRgG8+gJjaEC+MKkhk/0MJQ6PTC1IDv/JvLunds9lFJ
	 rHpxIhZ8JQDpR5v2CwMbrgGG4+dB8jYoehrI5Jpn6AvBJoBPTxZH88Ry8ithZKAJFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3gGtAGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B53606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 09:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3gGtAGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E8E41F000DE;
	Wed, 30 Dec 2026 09:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624151;
	bh=XMia+T/pTxmDgodKqvl0fHKnW3Ave+r5qlkG0fAD7P0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c3gGtAGPYxxkYzAos0VamtNZfKTB5SCtX63V9bLqytRv8LQZnBBPkDBq26zrSP+kW
	 ZLugrg2ry1XSk513XlIyeJZnzRe86sdIFddGMclPHilCJ/dcOHM63kHs3SL0X3DcQh
	 be1wxL7iNcff0qdCH8A/jRQqaD5dGtK2KjqWYFNKsgcmhGvdJmvyfdeRY5sBj5+6AL
	 XcXBoHPj3CLm2/BaGGrVEiDJnWkF3U+jDsl9XP74uoLVZbtqKZIWu2WhxRBER00vAd
	 +g8wwMVaemDhCifdLQY5RfmMjKrhcwdc7TJ4l8fFjMjeKs+1Szm6/MbtB140d5NlTr
	 eb0I6m7XoJ5ew==
Message-ID: <sashiko-outbox-292638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] KVM: arm64: Validate the host vCPU's VM in
 ctxt_has_mte()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minhong He" <heminhong@kylinos.cn>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261230093929.528614-1-heminhong@kylinos.cn>
References: <20261230093929.528614-1-heminhong@kylinos.cn>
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
Date: Wed, 30 Dec 2026 09:49:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] KVM: arm64: ctxt_has_mte() pKVM host-vCPU premise is
  unreachable
- [Medium] KVM: arm64: ctxt_has_mte() drops system_supports_mte() fast
  path
- [Low] KVM: arm64: Fixes trailer cites wrong commit for ctxt_has_mte()
--

commit f35118bc4ad048b2739812f887a955edd3310381
Author: Minhong He <heminhong@kylinos.cn>

> KVM: arm64: Validate the host vCPU's VM in ctxt_has_mte()
>
> Under pKVM, a host vCPU's ->kvm is host-writable, while ctxt_has_mte()
> follows it through kern_hyp_va() and dereferences kvm->arch.flags via
> kvm_has_mte() without validating it first.
>
> A malicious host can therefore point ->kvm at any address in the hyp
> linear map: an unmapped one faults at EL2 and panics the hypervisor,
> taking every protected VM down with it, while a mapped one lets the
> host probe bit 1 of an arbitrary word indirectly through the TFSR_EL1
> save/restore decision.
>
> Resolve the VM through vcpu_get_kvm()/vcpu_put_kvm(), as already done
> for enter_exception64() by commit cf533b4d3630 ("KVM: arm64: Validate the
> host vCPU's VM before reading it under pKVM"). A loaded (protected)
> vCPU resolves to the hyp VM directly; an unloaded host vCPU's ->kvm
> is read once and pinned, and a pointer the host never shared leaves
> TFSR handling disabled, matching the enter_exception64() behaviour.
>
> Note that this helper runs on both the host and guest save/restore
> paths, so a non-protected VM pays one pin/unpin pair per call, whereas
> protected VMs take the hyp VM fast path and are unaffected. The sibling
> ctxt_has_*() helpers share the same pattern and will be addressed
> separately.
>
> Fixes: ea7fc1bb1cd1b ("KVM: arm64: Introduce MTE VM feature")
> Cc: stable@vger.kernel.org
> Signed-off-by: Minhong He <heminhong@kylinos.cn>

[Severity: Low]
Does the Fixes tag point to the wrong commit?  Commit ea7fc1bb1cd1
("KVM: arm64: Introduce MTE VM feature") did not touch sysreg-sr.h or
add ctxt_has_mte(); that helper was introduced by commit e1f358b50464
("KVM: arm64: Save/restore MTE registers").

> diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/=
hyp/include/hyp/sysreg-sr.h
> index f033b6ff077b8..7ab3b6df23b7d 100644
> --- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
> +++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h

[ ... ]

> @@ -79,8 +81,14 @@ static inline void __sysreg_save_user_state(struct kvm=
_cpu_context *ctxt)
>  static inline bool ctxt_has_mte(struct kvm_cpu_context *ctxt)
>  {
>  	struct kvm_vcpu *vcpu =3D ctxt_to_vcpu(ctxt);
> +	struct kvm *kvm;
> +	bool has_mte;
> +
> +	kvm =3D vcpu_get_kvm(vcpu);
> +	has_mte =3D kvm && kvm_has_mte(kvm);
> +	vcpu_put_kvm(vcpu, kvm);
> =20
> -	return kvm_has_mte(kern_hyp_va(vcpu->kvm));
> +	return has_mte;
>  }

[Severity: Medium]
Can ctxt_has_mte() ever see an unloaded or host-writable vcpu->kvm under
pKVM?

In nVHE/pKVM, ctxt_has_mte() is only called from __kvm_vcpu_run() (and
hyp_panic() while __hyp_running_vcpu is set there).  Under pKVM,
__get_host_hyp_vcpus() in handle___kvm_vcpu_run() requires a loaded
hyp_vcpu for both protected and non-protected VMs.

__kvm_vcpu_run() therefore always runs on &hyp_vcpu->vcpu, whose kvm field
is initialized to &hyp_vm->kvm in EL2-private memory by
init_pkvm_hyp_vcpu().  Unlike enter_exception64() via
handle___kvm_adjust_pc(), no unloaded host_vcpu can reach ctxt_has_mte().

As a result, both protected and non-protected pKVM VMs hit
pkvm_get_loaded_hyp_vm() rather than the pin/unpin fallback described in
the commit message, adding redundant lookups just to return the
&hyp_vm->kvm pointer already in vcpu->kvm.

[Severity: Medium]
Does calling vcpu_get_kvm() unconditionally drop the system_supports_mte()
fast path on non-MTE hardware?

Previously, kvm_has_mte() checked system_supports_mte() first, so
short-circuit evaluation skipped loading vcpu->kvm when MTE was absent.

Because __kvm_vcpu_run() invokes ctxt_has_mte() four times per
VM-entry/VM-exit round-trip, this adds eight out-of-line calls to
pkvm_vcpu_get_kvm() and pkvm_vcpu_put_kvm() per world switch under pKVM,
even on non-MTE CPUs and for protected VMs.

If vcpu_get_kvm() is kept, an early if (!system_supports_mte()) return
false; before ctxt_to_vcpu() would preserve the fast path and match the
sibling ctxt_has_*() helpers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230093929.5286=
14-1-heminhong@kylinos.cn?part=3D1
