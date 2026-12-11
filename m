Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796970753;
	b=GxoU03IR0cTSIHgt02YTCftelTOJDH1XH+O0K4EMh4ZIQVLOlkZsH68KXTFLozOWEkfp
	 /3Ueb67+ZrDf3bjfpBGEv211yAyH/FS1B6m3oaT3dzq+HEvH12YFXfmY8cIxJNvboV9iE
	 i1jnCfHOGSN1isQjiS/VGRL823hX1IiGTYoWFqkACqLXk2YEYY+rBybN4aIxc4B1fI0uM
	 uu6u4aum0lOfzMg7Z6FcaAmomIH5VwNolAAflxpzSWRaehwHIzNc+XnGzc3c8NYxs+7YR
	 p08SczhFgFw5XDsUI9zqdldzIMffJpOd2+iSIBdSc85sJgL4tD8Ok0XxqEsS5KOO6xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970753;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RSvksaTyMjLChRrisFLm2sE07uEoMlwEo4VRW4+rpYI=;
	b=YQ0r3U9eGNnyFUYKcp6bomuRi4cHHVfRFN6VVV5LtavIPh+y/7ytN0jdknSO8yKbhJpw
	 akNM9237pwm8l4QmhS4HcgnrIXnn1rd42438NxQusFZdECYChvypuRT3gaARNnEKVBird
	 z5do78gTVs3UfChbuFP31+RUZzTFbodNw9sUzUDS3hkZI6i2YkSsiZ7Aepny2J69/n1tJ
	 0kBkatu4YF7U2uyjMcPeUAAp1zhoNcjKgmpFeOVZAATVeJiOP2/L9UFqjWaKmA/jc7HDw
	 eB4lbjCu0SroxK+uBKcf2uXbgleArWKxRGOhDOhGQyUWGtTIobwSavMLuVXCP7Qk8hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcWHyNGp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A22606A325;
	Fri, 11 Dec 2026 06:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KcWHyNGp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796970753;
	b=BBTokgXWqay8hosgzjUF+WTJc+Q+QolI9W5Ze0r6boh8fSPdmqS6v9Tro8xO5Fq8fQxK
	 FEFkHuOY9k9gNzVrP2ybM7OsbzKGeteinr1f4CmlR6VcQj1OT4PiP4tHQgOR/HVWjuIH6
	 MnhKhPZmXc4UoUp7Pnb63VH5tJKVNY3IEOmtg0sZlsb/m2VpdVTIHvaXmEeHg0e3lnmSr
	 /YqebUhBP62YMzSdJZVsvkCSrsb3hccC8o8twEj9uoRkng8RMGbzzqFLqb0da+nYj9ZDd
	 s97N1lIfV8RrN4dADxGjT3RSyQW7w+IRZhqiKObTTjBWnCPKw5pzitDz9VpLfcljmGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796970753;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RSvksaTyMjLChRrisFLm2sE07uEoMlwEo4VRW4+rpYI=;
	b=q/82cD3AX3v3zpfu4/1agBAXhKYLsNdRQeMFv9Gj4JdO+JEGFIG2xOEkoUjuGkRLk7P3
	 f2018Ti9tIfocTBZvfB3V37YCCtaSDeHHOP4lOqTevZHYvjw5z5QBMTwQ8obCOrVRB5Wm
	 IIcEzAcR2SH/i8kxMimX4IzpIWG+llZ79NXLEnvr8mDq94I6PSjtJc59LNk6/99uakTVP
	 fLn24nIPOKdT3ViwlU42AXOdUY/Q+/KtZRfhuEdyOBBLORe4kLCMWAu8HcjJ8fBK3dlxA
	 gzYlBfQFplLjLqoUCGqgKZ7tPsOWk5DpHIDMMv1V6G+PC9GI/ftblnSRIcfLAqKuINQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0304A1F00A07;
	Fri, 11 Dec 2026 06:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796970753;
	bh=RSvksaTyMjLChRrisFLm2sE07uEoMlwEo4VRW4+rpYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KcWHyNGpG4pnXN62gsO1m85rtE4n2GagRkkKeCW8lMVR9NPwLRK42Xm5sssQ6sQO3
	 4EQmuZjvU4SnMvxMPW47Z5rWRSm6NcdnCk6Ph16m9VFL/EdZlOIZD122Jf30YlPZHd
	 Vbp86WCcLsSU1rLIcRCd8wJgz61oTgJjR8lhUrPOsEhk7uryrptVQMOHuQtKa5pW+D
	 fnZ1YjpBwG93O6hR79Zi6G/KYJD8oeFLw8YiK5d7o6J+S7O7rUSHc+bgBRC3RkA02Q
	 WR5tnTfR/ZOS3BWac6jCgCQMJK1iNm10KUVC3D9gpajTUQM3ncYL45DO4EyJoEfIDS
	 16fKgNo6BGklw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80B765257C;
	Fri, 11 Dec 2026 06:32:31 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Fri, 11 Dec 2026 14:32:29 +0800
Subject: [PATCH v4 3/3] KVM: arm64: Only clamp MTE_frac when the VM has MTE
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
Message-Id: <20261211-kvmarm-resend-v2-20261208-v4-3-a0e7d79a6ac0@qq.com>
References: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
In-Reply-To: <20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796970749; l=2327;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=qWYuHN4Jl3010whSOngPZ5UxQRN7qq1lIwHq6bwdSTk=;
 b=zwvL42BPXShRmdKyR3zZpIdMa6ngjoGmAYosUYXuSTNM0q9qGJ5wvRS9TUVAPxkRyBhB91vYf
 7/N5lbHBSpJBR5F7n6+Fgz7ZUD+mxyRO6yj7DMO8zUSWFfp68fhbHLR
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


