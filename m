Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240163;
	b=yJEW09CblLmk4WHLOqR67YXMggPciGeJOVYsZauFVvRl0NjaZwWDMu6GmzSB2q2HUp13
	 8pdhI3XAn5bsHioENejeKSD9dnfiq/cQJwZmfSUMXkzZah9od8wglw8UKZwxK5SxIrRXi
	 HXX1LL9lq61C2jq5AHKmSKJjZw0/jOy/0xV2S4k2S0WmHL+FlIndAG7K3OP9zyPytL8GG
	 yDiYzSteSH/+TMaENrqohG8ysTsVOCP3pGWuhat93YYwKRK86aZd3Q5ecknQNNQHP92z3
	 43KDJTuZfiUEsKzfJ79I0lK3eq4OxIfp9KDX0u10E7ycKDtKiRVbdfT3sKnPgnYEX1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240163;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=CY5m5dxi2Bd9qZO/LvoFWk+7jsLkkO41Qsqixgg4L50=;
	b=MkOj0Vqq2xCWAiQxi4qF/XIyGSts1kuSX8f3f95LEpO4oDuVS8mBd1pt5ddD6k4BD3ig
	 NfDa6Kz0VdWtJf4R55CCl9ZjB1oVglrav1XBI4I2VmwNp48kHWhaXVUeayagAD4glxI3P
	 pNcsKVqgt9vFAb1pDtMOrz4jA+KsaSmTq7qVRNLpiIbOCv9jzCC2Zw6NHQigcp6/99ds7
	 LQhcPWqKsElHy2JyhT/8Ur0VA+gid98b2TbV77ZPDLHOEdgJtETfHLEqh1PcAKdU7D8gh
	 fbGIWfXCovHpnNCwNz6BimCkxfCfPyBoeDgeXyUDgwwRY2mpZBsSxdaK2yCB9H+ZEmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLp72qs4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F061F606A685;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLp72qs4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240162;
	b=0fR3rLlIUvUkvgeR5ai4/RYa7V++511S1cvcgTXQgr/eEEdQRlW2HZH5X0dwgprPpJh+
	 ODk1sUxnO6FCAfFkpiS9QJP173x0aS/hegaefuT96RjBe8YkA1lXa0uKHC1W+vOjPqROK
	 zX/EXpzPNiKaOZluLu5RtwKnDHjgc4gFYuNOumMYraCTyEduj+ldL3vLdu8tQNKv7zsOd
	 8Mr7xg4tAfkRCSfZAJisTHQZdcxJpfXrQRgLwdHiMVDXKcthbVOpIu71o1eetQzolIaUj
	 4s+gtSocbWolSEliN+rWjZlRxLhSIcbW+ckwTuzzAKDoNwJPAv5g6lRBUn4gJaF51SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=CY5m5dxi2Bd9qZO/LvoFWk+7jsLkkO41Qsqixgg4L50=;
	b=08K+CZAEYxkwrQ1cnckc8t87rL5M0LvmcLFrym99LryyKUPt4etjp4BcPJnYshp0nlcQ
	 JZ4U50awpavk9GO5rnpijRfbcFSuHX1sg6No0ZiyfOFK6eMwGugTO8NVsVKPvUvkmhcAf
	 9bG0usV+MeqM/agROeS3IkR3p2SLPyLJgewg/2ah1NhRFtWqX8dWpx/SYMSXpq3q+TuGS
	 2xR43OvVCJ9seUp8U/58yt8/AxTa/EgT/qIkAy+QEI14jA4krziikjcQErf5iOgJJuKeH
	 MTv9zkCMrtRCbUOy7/P5BFiWKhgSEa2jVIde8C+kOsBP+YC+IvHBWL438OYCxDqfMBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 188191F0156F;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240162;
	bh=CY5m5dxi2Bd9qZO/LvoFWk+7jsLkkO41Qsqixgg4L50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HLp72qs4FHK6NX1VKaB9qjlJazNNt8U6DYmz0dPcyqcxRGS9sUbC7vDY/wT1BSEVl
	 D/2pw7/rKEKzYn7YxlxoVzeQ7ze4ByYFLOgAF64Rvx74uLQ0i6eDh31Nf/5puT1A7L
	 Eiy2hsHRzpoTh+lhr3RKOF+SF0eS5+Uz9RLiQtwPcrfoU+szuHw4yGnR/PgYx21hwz
	 cdm1NXTUBdhalVvp8+/N0E8+aX17tcXVDUeQExNIqaiCvNROLdWjGG2l9uv++3WBjy
	 UNUfmRVC+IGTX6kPgsz+c+/5GkiNVeSyuH9zOHYb0lI92WJLUJoOrRf4gB5cpYQixh
	 zGk29SvmLOEUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E57253AB8;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Mon, 14 Dec 2026 17:22:37 +0800
Subject: [PATCH v5 2/3] KVM: arm64: Clear the guest's view of DISR_EL1 when
 RAS is hidden
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-kvmarm-resend-v2-20261208-v5-2-1c651d25174b@qq.com>
References: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
In-Reply-To: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240159; l=2495;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=rgaunuHYtuhcq6QD0TtTDWxAKxt9FZQ6/GWxGYvDHN8=;
 b=dOHwkoF2L7/5Ywa6C3qtni+cwOnkc4HjvSjBSu6kBCrWPmrvWjAsuD70NvY12C3f21MpxNNRR
 1L92myPK+QnDNS8gjjIerssVdKgWlZjz4cm0TOAWQ3YAqGO38ZxaPHk
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Minhang Zhang <zhangminhang@kylinos.cn>

On a RAS-capable host, KVM saves VDISR_EL2 into the DISR_EL1 slot
and restores it on entry unless the guest hypervisor owns the vSError
state. This can restore a non-zero value even when userspace has
hidden FEAT_RAS from the guest.

Write zero to VDISR_EL2 on entry to such a guest so that it sees a
clear DISR_EL1. Skip the corresponding read on exit. For guests with
RAS, keep selecting the saved register according to the vSError state
in use.

The nVHE host takes SErrors directly with HCR_EL2.AMO and
HCRX_EL2.TMEA clear. Skip switching VDISR_EL2 for the host as well,
avoiding unnecessary traps when running under nested virtualisation.

Fixes: 18fbc24707db ("KVM: arm64: nv: Use guest hypervisor's vSError state")
Suggested-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..f8284b241e4f 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -208,12 +208,12 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 	if (!has_vhe() && ctxt->__hyp_running_vcpu)
 		ctxt->regs.pstate	= read_sysreg_el2(SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!(ctxt_has_ras(ctxt) && ctxt_is_guest(ctxt)))
 		return;
 
 	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
 		ctxt_sys_reg(ctxt, DISR_EL1) = read_sysreg_s(SYS_VDISR_EL2);
-	else if (ctxt_has_ras(ctxt))
+	else
 		ctxt_sys_reg(ctxt, VDISR_EL2) = read_sysreg_s(SYS_VDISR_EL2);
 }
 
@@ -361,15 +361,16 @@ static inline void __sysreg_restore_el2_return_state(struct kvm_cpu_context *ctx
 	write_sysreg_el2(ctxt->regs.pc,			SYS_ELR);
 	write_sysreg_el2(pstate,			SYS_SPSR);
 
-	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN))
+	if (!cpus_have_final_cap(ARM64_HAS_RAS_EXTN) ||
+	    !ctxt_is_guest(ctxt))
 		return;
 
-	if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
+	if (!ctxt_has_ras(ctxt))
+		vdisr = 0;
+	else if (!vserror_state_is_nested(ctxt_to_vcpu(ctxt)))
 		vdisr = ctxt_sys_reg(ctxt, DISR_EL1);
-	else if (ctxt_has_ras(ctxt))
-		vdisr = ctxt_sys_reg(ctxt, VDISR_EL2);
 	else
-		vdisr = 0;
+		vdisr = ctxt_sys_reg(ctxt, VDISR_EL2);
 
 	write_sysreg_s(vdisr, SYS_VDISR_EL2);
 }

-- 
2.25.1


