Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901925;
	b=qaIOeVjbGT7xmo6rao8pcPo/r6VauGaWAQ6nade/MySDrN9EqEjmmmJQUGQaFEq+yeQi
	 3IFuXGN05tCJ0Uori+11r5JSGUbkQZvb/HaT/lKLoF2o0t2TSbtcaQjT4yE5HYTqVlQuI
	 cwRLnlNTMCVs1Qv3moF21ldn+hleKvGAUTaSjwh+xryqzblRAdf5GO5BE6k+ytAvbPVgm
	 JPmdazs9A51eeIDlxHkT9uWMnR4/l2YjhPjOomDS653lVH9xbDiNWoKB1I2Ot3wOdsw9x
	 +tKkbJPi+f2ofFrCBYMn2cGNtYz0GWv7gXOGlixd+pVKO5p/RGHhFT0Wm6WqAUGDDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901925;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RLtiaEshZYDA0sNSd7243lTuKZq3VocJmtl3LW/5Cdg=;
	b=J9xPUrx7hsHo36tkvafysE7OnaoR3tCZ7h2JOxEh4oUe7eeHYCdGBavz0JVFynPh9nVg
	 nV/s1UYG4svxGeZYfa3c+KucD3Ilf6RbbHAdSBnVQHyA6nJz+Qk6kMcHoB2jDizbpsW0P
	 juaVyvUxo2hKXR2vy5NYf1ysJxRzuFrs3hqqR/gDjBRF+eKkKAKO5p3hvgP2OieUqJgDw
	 PI6c8iA0IHqhCjPKQll1NwHph/iPzBv+BySFLUqv1h30tIl0G6qz02BS8l3qHROlayH0C
	 03a2VgBEBzYXC7cR5DW4tB2OOBoJsvV0r4izkBKkuQXxA+5RITPyLeIyiRWmfvbgyRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmjHPvyD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06D9606A321;
	Sat, 28 Nov 2026 21:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmjHPvyD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57401F000C1;
	Sat, 28 Nov 2026 21:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795901924;
	bh=RLtiaEshZYDA0sNSd7243lTuKZq3VocJmtl3LW/5Cdg=;
	h=From:Date:Subject:To:Cc;
	b=fmjHPvyDDEex7F54Es5rc9lggp04x6Gt4NLmom7yzHdaYpqlQP80+ioyRNwxEgyaU
	 udSpxvYqqcnkQ0u62Yq+t1MfwhWryjZAM8riTiy56EmgbC1s6n1CJ0j7NzFi/UZq9E
	 NmerffROSlCCSZyeVEHciW0Cr7taLpMWIbHNP3f0iq/YwSzLbv8EIRcEvZoLZzEa9W
	 WtUVwSpHME8iPQlaor2nS+4LQsu9ReEjizj6aKiD9T0VdXTdCRSzSaoNBEytdutkV+
	 YkC/wmMyYQ5untJJ+ZnGypOfWvE7kz27nm6lJgXsdDRLIB427WJtIk7VVPp0ZNlIlN
	 B2DeMmFN7VLZQ==
From: Mark Brown <broonie@kernel.org>
Date: Sat, 28 Nov 2026 21:33:52 +0000
Subject: [PATCH] KVM: arm64: Handle trapped reads of SCTLR2_EL2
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
Message-Id: <20261128-kvm-arm64-sctlr2-read-v1-1-a72a88a86215@kernel.org>
X-B4-Tracking: v=1; b=H4sIAMBIC2sC/yXM0Q6CMAyF4VchvbaJXdhMfBXDxRxFq4KmRUKy8
 O4MuPySc/4MxipscK0yKE9i8h0K6FRBesbhwShtMbizC0Tugu+px6h9qNHS+FGHyrHFwJ58Vxa
 Baijfn3In8969NYftf39xGrcYLMsK/N1ijnkAAAA=
X-Change-ID: 20261127-kvm-arm64-sctlr2-read-6e515f611614
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, Mark Brown <broonie@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1932; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fIdS1Dy0wAU5VCy+uMZuy03ZAvQGWwUEwXmTJ5u7rhE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLK5Pe//NDA1Vkppvzm/40b0nau+eeI3LmoW7WhP8tyue
 KyftzO2o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABO58oDhn32w9pSk5lWZPK37
 y2yvHv4aO/s5h131t+pX9sdy6n4lHWFkWCrGf2pqUYaT58o/+3rq9qppbNWVa7Rg9C5IvR518ON
 WdgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

A read of SCTLR2_EL2 from virtual EL2 can trap to the hypervisor for
local emulation.  The descriptor for it uses access_vm_reg(), which
is intended to handle writes trapped by HCR_EL2.TVM and calls BUG_ON()
for a read.

Use access_rw() for SCTLR2_EL2, as is done for SCTLR_EL2, which provides
a straightforward read path.  For the write path this drops the use of
kvm_toggle_cache() which checks if cache flushes or disabling of
HCR_EL2.TVM are required.  The cache state is not managed in SCTLR2_EL2
so a write to it cannot trigger a flush.  If the caches were already on
we would delay disabling HCR_EL2.TVM.  Since SCTLR2_EL2 should only be
present on systems with FEAT_S2FWB this should not occur, but in any
case it would be a performance rather than correctness issue.

Fixes: 81fbef164766 ("KVM: arm64: Wire up SCTLR2_ELx sysreg descriptors")
Signed-off-by: Mark Brown <broonie@kernel.org>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/sys_regs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index c7d91138a6d4..6bc0bccfcda4 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3833,7 +3833,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	EL2_REG_VNCR(VMPIDR_EL2, reset_unknown, 0),
 	EL2_REG(SCTLR_EL2, access_rw, reset_val, SCTLR_EL2_RES1),
 	EL2_REG(ACTLR_EL2, access_rw, reset_val, 0),
-	EL2_REG_FILTERED(SCTLR2_EL2, access_vm_reg, reset_val, 0,
+	EL2_REG_FILTERED(SCTLR2_EL2, access_rw, reset_val, 0,
 			 sctlr2_el2_visibility),
 	EL2_REG_VNCR(HCR_EL2, reset_hcr, 0),
 	EL2_REG(MDCR_EL2, access_mdcr, reset_mdcr, 0),

---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
change-id: 20261127-kvm-arm64-sctlr2-read-6e515f611614

Best regards,
--  
Mark Brown <broonie@kernel.org>

