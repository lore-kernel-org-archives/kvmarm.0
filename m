Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647352;
	b=KxvCeaeD8crvD/cODzNzfgaRkbBUCXz0ciK+2Rwf7Fpy3/9Rp3LbQ+OGk0oo4lQN8jCX
	 jJAiSNuN6mY879TyAsnWcegu/rHQpoNaNUlT7hLo/BFNKsyABkYjgLdVS+ABisUC8HN35
	 97yrZxf3m8A2yh3NydHjaKeoHroZxUkvW4Wdcd9RYP6kN+SJwOLrFqddArDfuETHwcFqx
	 Qv/NZFlZrXE4kC2cfpQOLtO6gjKutpTVPs8imDkTS/+OofFSM0uoQHFZUwe3NEKIzO6xJ
	 3ZotiD81PMSdOCZTIU0oLbdfg+nG4boIvL9kKE/HtSg7oo3eEoajEXPEPgVk3A6UffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647352;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-SA-Exim-Connect-IP:
	 X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=4BDS3eH438yvFZcdhSsWpFCcCiqE6fuzZGx4mNiVRHU=;
	b=fvcgfTzlEk70HJMIMFalukKbyaKEPbTZzCCWxoQU8zu/B6Sl+BaOkrTUNK9qLeGdS+iK
	 1JMACLUeTElHcUDbmcHIvjGt39hE41TmxKLbMECwyrkEq4iT2+RetVkz35mcnl1c26K3c
	 BE131L/vWqlnDpvIm/f+uKvsDhC6aJWZnPfN0tkFVOObDftGpTugi2TLXXRUhdfoTGi+X
	 Gq2tLhBnGLqpsaY0RCu//DNXyW9BuII64OGaEiA1mv4IkJYMlz/vD7U+64SgvWSXfkxLL
	 sUgK/LZQoio43ELhqxaGBmId4ACsieBpwbckPsTfjutkrRCHIxO/dCQTilCiuYI1H8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4uO8K5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D74A606A31F;
	Mon,  7 Dec 2026 12:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4uO8K5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A281F00936;
	Mon,  7 Dec 2026 12:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647351;
	bh=4BDS3eH438yvFZcdhSsWpFCcCiqE6fuzZGx4mNiVRHU=;
	h=From:To:Cc:Subject:Date;
	b=fu4uO8K53hUJWPo1+2toui2wOu35+gQagJe1L1XdlDI0+EAsH28bDzjzJovUOBKhM
	 HG7gpFL1csYlw2VIoxKwOJAwZAXdRkWRKTrMsd5WnvfkyNMgBCaZHU+QYs/EbD0aKE
	 uH0nMrxlH+ee/eqMbYf1iPLevsqRDBIB3SO4LxmdWs5EYJZQeIEQgGGTsYeVxo4Uvt
	 9TtBCbN2Etf02/0xnT+w2WBKnUrPI7RnFeTgkwu1FgbgGlVpDCXm1RiqopE/RXuZdN
	 WmcTA3b/uMvhdu/OjEaFks0FwI5xfCOa14i4FXVfdH1fygbjPsW3osNnmVKnseVbpI
	 zN5NkokxpVggQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaY33-000000088n6-3h3h;
	Mon, 07 Dec 2026 12:42:30 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: Fix fault reporting when the walk configuration is invalid
Date: Mon,  7 Dec 2026 12:42:27 +0000
Message-ID: <20261207124227.1569755-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, dan@pereq.eu, stable@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

In all cases where the parameters defining a walk are invalid, the
reported fault is at level 0, and just 0. The start level is never used.

Fix the nonsense introduced by dabf9f73fed86 ("KVM: arm64: Report faults
from S1 walk setup at the expected start level") and stick to 0.

Reported-by: Dan Carpenter <dan@pereq.eu>
Link: https://lore.kernel.org/r/awk7z5-ZlzQDqfcz@stanley.mountain
Fixes: dabf9f73fed86 ("KVM: arm64: Report faults from S1 walk setup at the expected start level")
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/at.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c29..9884c4afa36cb 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -422,8 +422,8 @@ static int setup_s1_walk(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* Translation Fault on level 0 */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 
-- 
2.47.3

