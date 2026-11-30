Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057042;
	b=skEAGQMZbvBD9neVK8LZrTlvMjJ7EGG558HvgqwaIGpnTI63GhgnUZ1OBUtvvPt8RF9t
	 JsFje2P89Zl9rRVr099N/BpHnaMB0F6l2sg2GfDuTOmymbwxo83O4N3e1JoIJK8Viefv+
	 EFiG/8jS70+D5i3wzPCFGNQvuyc6eKj9WEIxbiDZGlnpWL9sBR9JV+zAeJ0ubSomzYrj2
	 Tc8Ca/w/+73SNNSysdlr4xHZUXULIazCpKF//KHbU8Ns2mYByEuIxKgrrBhJjyjmznbf2
	 bpqhboPJnaAJQKC37n1KBmwKwZ4pdjJWJCJgrHqjzRUawjGj917N96lNCr3gtcXZt7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057042;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bCfpK1RCbOPu9AoI5slU/6HnyP/k1FrsaNlh29snc5w=;
	b=Liq0X5VP28FWgohFXX/Tf4U0oZfck1gEb7GGtk0fsGOptut00S3+husE58xEmU0wB6sn
	 84G5NUIgQ9EwLWIQykExekpTvYJ6jMepCkcIxJmwi+YsNu8swS4CUTn58WTYX+/dQWTD7
	 Re9jlzBzKTXmkvuaef0bVTwX1fZMzoBhUV6mkcpIVJIx3zNxdp9ZMkQVRzthbgw0d3UUx
	 zP1pQEEHf4SGlC66jmsOJ30nqOk09awXkjcMAxNL+Qwom7O0OUUQ4rSByKBr8y4v9GGX7
	 uS1sYC79RM29MJwz2FQ6nitW78I5t0PVsqFjAmMJWZ05LKMg6TJV+RX5RV5Kor5IitA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k3RStC/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873AE606A31C;
	Mon, 30 Nov 2026 16:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3RStC/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6A461F00930;
	Mon, 30 Nov 2026 16:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057042;
	bh=bCfpK1RCbOPu9AoI5slU/6HnyP/k1FrsaNlh29snc5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=k3RStC/E1dTRtNge+MY8zHI5rM6PZoHKJTAdFPuVUIaRmoJhvmf8sLrn+th72HuDc
	 uYUKexrdYVvZDSsNks+iHgo8+e7jal9Ljy+ZF9NAt0wWO/fIvl4W2Ix9397PTZHG9b
	 1R00g3sIViqxj2HuD4wYAh0PLY77Mvqr+vI63zfBzHLvslN42z/iGf+LkYjeQPErjp
	 vdYCrhw4IsqgokCctkF8cE8jlv3LYkOThfZbyAmxveRwyiHAlZonewEtzk2vZszlix
	 Bdfa6toPCPIV/gPJ8Iq/EpkPg1O0SAwZjthFZJq/bll/x2IKE0qD/ExGOFiX3VnV0l
	 8SDna54yrvW8g==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:55 +0000
Subject: [PATCH v22 14/16] KVM: selftests: arm64: Only restore SPSR_EL1 and
 ELR_EL1 if they change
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
Message-Id: <20261130-arm64-gcs-v22-14-80454edf47ea@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1608; i=broonie@kernel.org;
 h=from:subject:message-id; bh=hIr421lfzmpVGZQvlGHA7UaIzmHd8mPkzGqecoHazuc=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l3esnnE6cslW8UWmzRZHmPd++9XCtss7/sBmZymP3
 /NN0r/t6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEHrkz/Pfvj13e2SwvYV8r
 ELI5hekqp85evS+xoUZnZ947c4rPaCXDP93fK2aKpOycuP1Blff2x3E9xv8ftOW/PRm7UfXUr3e
 eSvwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

When EXLOCK is enabled for ELx writes to SPSR_ELx and ELR_ELx generate
GCS exceptions. Currently the selftest helpers unconditionally reload the
saved values for these registers regardless of if the handler didn't change
them. This gets in the way of EXLOCK testing, making it hard to generate
contexts which will generate an invalid ERET since we never get as far as
doing an exception return while EXLOCK is enabled.

In order to facilitate testing of nested virtualisation emulation of EXLOCK
change our reloads into read/modify/write cycles, suppressing the writes
when they would not change the value in the register.

Reviewed-by: Leonardo Bras <leo.bras@arm.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 tools/testing/selftests/kvm/lib/arm64/handlers.S | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/tools/testing/selftests/kvm/lib/arm64/handlers.S b/tools/testing/selftests/kvm/lib/arm64/handlers.S
index 0e443eadfac6..367c22d61cba 100644
--- a/tools/testing/selftests/kvm/lib/arm64/handlers.S
+++ b/tools/testing/selftests/kvm/lib/arm64/handlers.S
@@ -33,8 +33,18 @@
 
 .macro restore_registers
 	ldp	x1, x2, [sp, #16 * 16] /* PC, PSTATE */
+
+	/* Suppress redundant writes to support GCS exception lock testing */
+	mrs	x3, elr_el1
+	cmp	x1, x3
+	beq	.Lskip_elr_\@
 	msr	elr_el1, x1
+.Lskip_elr_\@:
+	mrs	x3, spsr_el1
+	cmp	x2, x3
+	beq	.Lskip_spsr_\@
 	msr	spsr_el1, x2
+.Lskip_spsr_\@:
 
 	/* sp is not restored */
 	ldp	x30, xzr, [sp, #16 * 15] /* x30, SP */

-- 
2.47.3

