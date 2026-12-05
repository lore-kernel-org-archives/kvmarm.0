Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467298;
	b=axr2RQHA190H66o38maNKScyqTQ5lypvnwM7LDR8dl+kGkToFHL8Pb/Lvjmh5QPbRxGi
	 OfJUDqI06LYhPx3ERBijnrUkYnhMsH/MgBbmZslEQ5sqaQIIHsieSZ+lNLnXRE06tXmhI
	 WtbhU39R8ELIUmFiKgc/eJux/CIaBr+Knt6PKPF3ocJ2rgaGCsRtKzYqzByCyGUACAO07
	 5snjgeM3ZCHI9pJfIScrFHIvV5SGDcQ5uOnCU655I/PSlyllIZ2zUiUhpH3pnRmJAW+GL
	 rMBIb+40fJiJJMgPs2Gh4QZINjKaFfcn07YgU+8t7rnRqQvhfOll61n5WRfFEw8u7WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467298;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=FGDr2YIix0TavCco1RwbOkjejL/le/NQGgp0Ceh7slY=;
	b=hJmcuxOiebc1waeQQSlymN4rfbhpfCkcI4l9ZdTr5fLoySO+n4Kx7uB4aYOPQlEi4MSX
	 KKwPBqhHesMzvECiOIL58q2L0ZhU/cgvs3h46DxiTHwiteyEGRLIsmZZOQ1LN3QSX9HTh
	 gGUrfTTvTrc2wS3K/0u49Y1maOM3Fr8xnraZLdq/jvGNMl/jf9gEBPKxN5Xzxzr0FkG5q
	 a+qfIX/3lOCc1rCiXtsxqsQL2ZZxqpEhSQjT12HiWmdoI8of++f43bXC8OeAxyS9IuY9U
	 1V8MRKk75LHl7M5rgLp0hXqVlXbtHhUbi8JsX7CdsjtXCt5mszDcKHObQQyJzwaOA8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThUQk0wm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1C5606A6BA;
	Sat,  5 Dec 2026 10:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThUQk0wm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5121F00A1A;
	Sat,  5 Dec 2026 10:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467298;
	bh=FGDr2YIix0TavCco1RwbOkjejL/le/NQGgp0Ceh7slY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ThUQk0wm9NNvDaCjZO/3u3DOZi6UiFbx4E8G/u6FoVD4t3otP/OlBVYK7OJxodSVp
	 QwEa8KoRfbmSEMq+voTsDaGqMFI562WPHHyXfS2VCIyztp1WgqeVoaMBm39+kETITW
	 r/9Kt/4hYLNocO1fOot7p7jifI4sK+Xi3tOh4KteepJJVKCPwtKiQfsyjL/4eHcoTx
	 /dAttxJNKQhSvKljVAi9tAwdGfauNamaCHqX31H2ZOr1ecDnMVlh/emYkL0MH9eYVX
	 qezXn/7HLX4Bnez7x4qCyJyd2RHe8ta0vOe8j8DY4thlMI1A+4pCl+MrcrF20BUaAE
	 yZNOx+dItLC9g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCy-00000007UT8-39km;
	Sat, 05 Dec 2026 10:41:36 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org,
	Stefan Teodorescu <fane@google.com>,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 6.12.y 3/5] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Sat,  5 Dec 2026 10:41:29 +0000
Message-ID: <20261205104132.1432014-4-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104132.1432014-1-maz@kernel.org>
References: <20261205104132.1432014-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, fane@google.com, melotti@google.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

commit 6ddf1c750857c66c25bf1e7d13b29bcfd06634f5 upstream.

Do not blindly trust the vINTID field coming from KVM, and reject
anything that is out of the boundaries that the hardware ITS is
configured to support. These LPIs can still be injected as purely
virtual interrupt.

Fixes: d011e4e654d7f ("irqchip/gic-v3-its: Add VLPI map/unmap operations")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index a14ce3c422b7e..06c57aaa40cd6 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1925,7 +1925,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.47.3

