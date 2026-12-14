Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240163;
	b=eHrpjwOEe7a7LnHAm4yi7C7mjDLy+yAeDFd3FToDg9rc/kCVpomwitMzBKp4a0iphU1K
	 3W0aw0YEIpIZr9f/rfJRHsdtliWTvjwXX88px7TPe00rY3ePJ47zeiu6xTG+aOYIhHTWR
	 zTLYXYSvyGWBPvJwI1cERRNR3kDT7vX599hxPb82L1BYB5IA7B9H21q5Dn3JZgvlePHQq
	 +OUNjWlJM4l/pc/MAAoKaot3Y5cTVnZdQ1ovcOIoHQhYckjdzEDdLQ8Ot75PdaixC0V60
	 2mVhTBdpabu7tpXrmW+VT+0vlwHj6ixOC2zfADkXjlhcoV7kl0xKYY69YTIadyxnquA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240163;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=idfZG6FVrZ3s0t1EjIcxxev76LaN/ygtU8u1N79jbVs=;
	b=ZweEsVTMk+RN+vSwJTTISa7hSPEEyp2JFBIdDOeO+TvwVtFMH8v5eQjBG34ozZWJmDAK
	 DTnjk4jVdMB9bFCHC0WRGJ049YJb/GDzIsRKtXZkrhDcYLFyI2FxByBwhhVvxuoCw+wCj
	 bvPK2E+U084E73qGDC6L+U4d+0K3y5XWc5aj/vspu4k3r3eGyo3YZAUqANgiP2xoIk7hR
	 u46SsyWTqfDFc+m2s/yqnBV1OOdOsFu9/FgJBX5H6fv37vpbUiYjk4C/PHpEA+ZADltVP
	 Jq+XUe7l67ns0rfzjLAjtdi87+kpbdYeMHHrAfFo3h2gELhW6szbnuKbvGCl4pOmU4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYtmeH66;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566A5606A33E;
	Mon, 14 Dec 2026 09:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYtmeH66
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240163;
	b=SsIk8Dk7jDtWjHEjMDM76nICtXf94P/mqw1GoTZTqC4QprXQH1RFNzix9hHhhVvjtLIW
	 G94Ma6y8icxHI3/GArRQ5gglEEb4DMAWWL0HjM+y2z4C6kF7nszNRgIXI3XzN7hCpD/5T
	 G6z1Ow1Za1mOlSW6oPjvJeMvN7qW7YsMPzQzVdbCf7nQ/D2y4cBxxxfgYbghAvJzsOh2w
	 f05J9TNxuwelmXXPO3f/IXZknHLHyijilacCrZgIdTxph6Lg584otVZkxCuTB2G8J7RfL
	 Z+r1AfgFno4dwiDcq7VrdJvBVUg4ZDBqDVb/IO4wH2sL6J7NI7mjukEDbSIWGypM3bA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240163;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=idfZG6FVrZ3s0t1EjIcxxev76LaN/ygtU8u1N79jbVs=;
	b=q4yh//Im48cZSUSlJxv/SsE3+FYYxE2njNGkRzvEXhmzHy6DfEMKm81snuJ0sza+NeA+
	 3xnj1+v0yhcKixY3Buf5oKRf84w8obpFaC7NrID69IEW+oLEc7ovbOXJNQCcUBInLL7db
	 5CFTZsrwtfk1/c2qebtWZrYyr4S1eRpkHX1L0PGZJzluSZIZTlcjhI+yf3EuvGdmbeyfw
	 zajIO3W1DtCd+FcWVBM/Y/NkJefrtJlmwJ2Pza31XwXYon80lUS+5VeG1zfA/4YkH9AzM
	 gzkRzpsPp/rR/GdGQbHFYyDt6xr/YHzQARB4qe1j/E41+8UCYrE27z4+Nw2ZChBv4PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48A1A1F01577;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240163;
	bh=idfZG6FVrZ3s0t1EjIcxxev76LaN/ygtU8u1N79jbVs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aYtmeH662f7AsHYrmHsjSWYvZa9qLTaFG1IGuTe648dTyak00CRqrsm5n1eX1wYsz
	 U0rMVxjd/TpzTDC+WKDU1gzSqBTk8pWRYhd5pUsw96gc7i0ntF1TKsX5KgaynMVnMU
	 dxB1a9znYF2EcvtOZk9uIAUC58XM7X2ngsx84WIBgrVGfXkm1NYQ/kEqqifoMetV8H
	 8EfgP4KxrXwyp7hLJ4DvzEe0U8jJGLTun7j0rV3KMwOgSuFhTY4rUTwF5f9Zohrspd
	 4qxB4p6tH4vfE+SeB5SGTuuGOTLrhyJxTlWgsUeR+4WprAJxJXuDKsNsn3p8FY3iyP
	 Gzg9y7Jpjplgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF24453ABC;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Mon, 14 Dec 2026 17:22:38 +0800
Subject: [PATCH v5 3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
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
Message-Id: <20261214-kvmarm-resend-v2-20261208-v5-3-1c651d25174b@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240159; l=2373;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=MJOGuoAQ33r78+u3AFUmR6/Okhe80lLwmyMDNWyE2EA=;
 b=0Ra6yj50TMduaJ+WOGOVp5B98/US3vmrCxMBSurt06+aO0iaXGDZo1MV0qC+lZIzz3DAbD+nX
 vsWWj4i8IJzDL1NXltxBUnT5Dc2iSnXLsUHvL+VKCsNeQ7HPyXuSaM+
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Minhang Zhang <zhangminhang@kylinos.cn>

On a host with ID_AA64PFR1_EL1.MTE == 2 and MTE_frac == 0xf,
set_id_aa64pfr1_el1() rewrites a userspace MTE_frac value of 0 to 0xf.
This preserves compatibility with older KVM versions that hid MTE_frac,
without advertising asynchronous tag check faults that the host does
not support.

The rewrite also applies to VMs without MTE. For these VMs,
sanitise_id_aa64pfr1_el1() clears both MTE and MTE_frac, so userspace
reads MTE_frac == 0. Writing that value back changes it to 0xf, which
does not match the sanitised value of this non-writable field.

When restoring the register to a VM whose ID registers have not yet
been finalised, this causes arm64_check_features() to return -E2BIG,
which set_id_reg() translates to -EINVAL for KVM_SET_ONE_REG. This can
prevent userspace from restoring a VM even though MTE is disabled.

Checking the VM's MTE capability alone is insufficient: nested
virtualisation also hides MTE and MTE_frac, even when that capability
is enabled.

Use the MTE field from KVM's sanitised ID register, which includes both
the VM's MTE capability and the nested virtualisation restrictions.
Only apply the compatibility rewrite when that field reports MTE2,
leaving MTE_frac at zero for VMs where KVM hides MTE.

Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 5555e17a7710..72340b64efab 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -2364,8 +2364,9 @@ static int set_id_aa64pfr1_el1(struct kvm_vcpu *vcpu,
 			       const struct sys_reg_desc *rd, u64 user_val)
 {
 	u64 hw_val = read_sanitised_ftr_reg(SYS_ID_AA64PFR1_EL1);
+	u64 vm_val = kvm_read_sanitised_id_reg(vcpu, rd);
 	u64 mpam_mask = ID_AA64PFR1_EL1_MPAM_frac_MASK;
-	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, hw_val);
+	u8 mte = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE, vm_val);
 	u8 user_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, user_val);
 	u8 hw_mte_frac = SYS_FIELD_GET(ID_AA64PFR1_EL1, MTE_frac, hw_val);
 

-- 
2.25.1


