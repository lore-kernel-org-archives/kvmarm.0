Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778402;
	b=hz6I8Lew2eM8woTNxvM73f543RmCm9aL9J21wTGcmNc/nTED6fNRhhuCKgGVJkxzpSA5
	 5FQOAsCatezu4siacAlS+ypyp9VT0QxSeg4qTf9IakiJesG3764B5JS1yy1jEHsHh4ZlD
	 kh8AAjsnOIlMKI+KlM1HCaMdePjqxLXIHPaC+L17L9cWJ023OYpJ/sErcK0sypFZNukee
	 47BOny09RFYb7jMP1EHQiTvLOkHdbqoHtlAJfuVpTGg7pts165Delv20HLSehhFTJgB02
	 Ny2rYVkyuRLqoPdhv5Bf0FLrgeMuDQVdnRcqTwaWp+8eFenFkJsWSlJ6lNZW8L6M8iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778402;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Nf9DSjK74T0i4HkNEzQK/Nv2ts/uPgfrDX0sX0tm4Z8=;
	b=wUsyNUEFCN92Pcdzfh2EvMo49/vq/UrX0fySrzXdaAQutl1ASAkiY2Jvw+PwFRfHDzK+
	 YIOiaVX8R459Uh6HGMkeWTDP9F+g8XWeDMYJwrLlqoq/HgbuzSAWq9YoPUqGeKYLV/jdO
	 /vzCYOaBMS1Kt0h3cC60VPxIR1YG1YMK2NHrMZDfAaZ+yqxdKnUPPSayEqaLjzWDApyIs
	 YIqTCHUmGhj7R7ENVj7yaDhvCPREyaciuVTN8L/MEt1VLqL0EoXz0ZJx9kEcr9bW35h7G
	 CbGL9VmxluJp/7JGnS2mmMUZC1nEjdzv9H4AYwuFrxPpAiZ3WIVGksYlftq6W2Rpj/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhXlKwWd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488CA606A336;
	Wed,  9 Dec 2026 01:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhXlKwWd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778402;
	b=VcFGS95z0DVAmHSPnxN9/N0zAA/6O4ohlESpNJXMUz18aN20XBjf3YA+M24VL57vVGDS
	 kyWFcPCHZ+mJIs441gN10DmfvYT968iggrVrmIn4Dq3bawAjMZc5VPGcIxyh7RRHxWrZa
	 2YjbAfe8lGigLu5G6eYJutHavfb4zFik0NPCEF3CrbG3744KeMPtCWBMqihK1c+u3YTvn
	 L6hfvYrxFHk7lgaSluF/j9HnqasFxbahc0oGOqAaHDVNNfzwEmcT0OSVmuY17koIv2nZz
	 407JAKPdEw9FnH0dtDRwVwpkLuGDqnVGp3iWOrb9hviTFr0thSz9bPNEwAwsUlZkcHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778402;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Nf9DSjK74T0i4HkNEzQK/Nv2ts/uPgfrDX0sX0tm4Z8=;
	b=zitEcn0iPDLkdRy26DI2bkKmTHgHiEMA4atgMLPcSuwk/i4HbOTnLYt0sn5xpckU8SER
	 TISxcKDMOSrh3t6Vuo8VzGaQG3i9llLScU3KtPzsqWqIvJI73+P3VaiGEVaOFrrERLk6g
	 ozh5jsMaTbiyAHI5sOJ/Yk2RvjqXrr55wErtNm6pnFYdVa9CRA+Ino6GRB6VlFtcdpkSR
	 xTlaOkihIbY3+z3yCW+ML5ZH15qonV1LJ07WQfE0qVS0orJWwc+gPqbGvMhez0OgXa8CO
	 3aGjBrG2DufJNRE3+ZKhmmA+Gu3OBLVyzRAJnKfe8+E/eU5GZJPM+UDNgfpKQOgAkCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDC5F1F00A06;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778402;
	bh=Nf9DSjK74T0i4HkNEzQK/Nv2ts/uPgfrDX0sX0tm4Z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hhXlKwWdp+iSCEO0/puz9lCNOjaebFkhrreMhoxmnKCdkhHYIowlVBkBJCbR+0n54
	 hgGDXGgalBGCzFJxr4RBF3Kc8sPsEO3UGf0Nco+lJTcSDHzFLgvmrqXmuKqdiMDxl1
	 oFMxO4iCc+7dVMkzublBeD85+Uhb/uTU+/wqormwFovjSTfGzPWAs8udB4gs51IfMC
	 1qOySwHke833KxfzqZ14hJ2RUbMT2q6DG6GEpSu5W9C0EnM+G/on6v/LT3G/6lqnpq
	 ao8/Z9J3yQ1IfWmldYIf+IV84s4aln6l8F67ySmNCd3x+3jyd0b6ZgM+1/AGZpKsx0
	 0niPGp44Zahaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7590C5166A;
	Wed,  9 Dec 2026 01:06:40 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Wed, 09 Dec 2026 09:06:33 +0800
Subject: [PATCH RESEND v2 3/3] KVM: arm64: Only clamp MTE_frac when the VM
 has MTE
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
Message-Id: <20261209-kvmarm-resend-v2-20261208-v2-3-d5668bd97691@qq.com>
References: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
In-Reply-To: <20261209-kvmarm-resend-v2-20261208-v2-0-d5668bd97691@qq.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778398; l=2327;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=SKJnc3YpRWleBASZUz2hSJ8ugfo3OhT+a9vvj1eDDOM=;
 b=FNuvhTMSqKooF0CoBnkT2DrZF6R8Ac1C2eEugmm/Lnh1nx5qEHDI3cNUPwCI5ra/6Bu2jUFRJ
 Hb0xNPi+UqgAixIMlSblhNdb/2HEhxYdMu7k2eYO5rLpGzq8LfNJYIt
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
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 3eb872c11428..bdb8da50d74f 100644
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


