Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056985;
	b=P1DDGq7gbAordyRCYFg76MJBf2J3ANlQ0Q1uy0skGofVFAcu/btXIMwUiIy1yn8r2vyF
	 Fs9/dTP+lpdYCURGW0VfQQDackNZvPDnlwdTDtycwBn2k3stGpmT0LOQXT1POxz24jh9U
	 lEkZoLkps8NrewrUd1g1rOBWn2y7XI6MunmP1htrXg42ZV9uKtT8ElIHu/3TrjMw1eqJI
	 bfuwlZezWNYbycwAXL9vNW8XZ4qk8tin1BugQ0E6fvCDvg7E9GZ7hMC2LQe80bAA/AdPh
	 qyvIUITwnF6mh22skzYhzRd8TatQeFgfFtdFHMylQ0Zdl0MfyBqy74rPoe/+IVF1grQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056985;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O+Lz181Zp5wxzBHu6mQfPZ4aEHM4lwd8x8ab1ON17cQ=;
	b=q/Es7rZKYVNZvCc9ivHocPKebEta1l24gmFqaKuUvGrSdjRs2P6mr4xu71+CNJlQOXwl
	 F47fI07Fp/RWGw61vy+VT8lGiC+D0MZXqdFJX6AytvjHEjEJgKmyWbP+9p5A+HvRnuyG8
	 AT2QdFccmDZinZSjdCVzU/+TtYu0hodyY46UHWafetReltmQy45ov5GYGUp8cGg2JoapV
	 OwZ0+fLlok1qlPThrOJtO77xCgV+3HF7EouaUI8YXL45ctjk0l0tiVo2oMze2q1jDcrOr
	 iQaH5DqUMGgz2MAu1MT/DOMlc936SorQf+T+yTBM2qr6acDB9CJIvvBzM4lHIOK3Zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhZHuSCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82ECC606A31C;
	Mon, 30 Nov 2026 16:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhZHuSCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC431F00898;
	Mon, 30 Nov 2026 16:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056985;
	bh=O+Lz181Zp5wxzBHu6mQfPZ4aEHM4lwd8x8ab1ON17cQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JhZHuSCVT1lwfC2ArdiQGryNKUd2hB3ZRP5NRn9lQWgrKearrM97SA9SraX3ZVgTu
	 RsA0B8tYVqvPgoUuMBNrEzZQFjTInbn5nGkkogBSdAKtrqPatF37yOdbReKGr+bziD
	 N6zsIgaK/7f/4kkITmDphTDTaDj48hzWuB522xKtOTRAxCb0G7B2/KGhIkIATOTSDH
	 rZEYydCFagd+ZWiRDSP9d8QsCbw3lGChsKiWVgd63mdG1BqZjDRr79Bq4SzW5osACE
	 HYrT0lA0nd5nMb1UONH09ENbtRjpnD4nFtQ1irxAC4QREqihyERHUPdEKd7X7oIs+e
	 mFbYV+TGx+pEA==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:42 +0000
Subject: [PATCH v22 01/16] arm64/gcs: Ensure FGTs for EL1 GCS instructions
 are disabled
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
Message-Id: <20261130-arm64-gcs-v22-1-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1006; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ZD7V3+h3JH717VCxhup1bRYNNV1b52cEdPkdhqqVbUE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7cHrhQxVo05lCmZ8/7sdfsW9z1eP85cUc/iXbMj7
 y7/loDTHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhI0SGGP9x87ClhWzqOvry4
 0NUkevqS3HTBv87iXwxtl1zds8w/yZCRocEmL9UxsVlORYf9a8cLpgt/QgNuhRnlzc6NjCkvWSL
 BBAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The initial EL2 setup for GCS did not include disabling of EL1 usage of
GCS instructions, also disable these traps.

Fixes: ff5181d8a2a8 ("arm64/gcs: Provide basic EL2 setup to allow GCS usage at EL0 and EL1")
Reviewed-by: Leonardo Bras <leo.bras@arm.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/include/asm/el2_setup.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/include/asm/el2_setup.h b/arch/arm64/include/asm/el2_setup.h
index 12a500181291..93ad6913ac80 100644
--- a/arch/arm64/include/asm/el2_setup.h
+++ b/arch/arm64/include/asm/el2_setup.h
@@ -393,6 +393,11 @@
 	orr	x0, x0, #HFGRTR_EL2_nGCS_EL1_MASK
 	orr	x0, x0, #HFGRTR_EL2_nGCS_EL0_MASK
 
+	/* Disable traps of GCS instructions at EL1 */
+	orr	x2, x2, #HFGITR_EL2_nGCSEPP_MASK
+	orr	x2, x2, #HFGITR_EL2_nGCSSTR_EL1_MASK
+	orr	x2, x2, #HFGITR_EL2_nGCSPUSHM_EL1_MASK
+
 .Lskip_gce_fgt_\@:
 
 .Lset_fgt_\@:

-- 
2.47.3

