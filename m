Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467306;
	b=0+WD2ebow8t+rMeLznOKAlq6EC/xYExsx0ZC8tYBzkVIrGuxhZAK61XUrDCAtDDWYxAU
	 rx22KjOZEp0myOW5oMI8I1zOhWXJLb+iZmx4Wjm6hw+vg1REdx2RlaeI/5YNrG8dpa1bC
	 FKcB+3N/LcXpxzhn3OlP0mRS/iq4riDKjOpFMY9cekIJOm2tN6ITcX+YOdC5S9bOn/LiL
	 OliJUeQ5fAJ6WH2gxTpi2qEVwnkhUWvtFBgHBj3KfuB4kHCuoTXwceB9AdoitIylqPQXH
	 GCv+ifI8kpyNzAeggdoueAhHzecaD4sDupcIwqwiYNNy1IusE7VkMCnZZ1+RReWJG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467306;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=wSlF1pQhvvDtd0T6g3CfjcjHTw2IPLTLNlgNtp4rPlo=;
	b=2BmtCWKTwcwl/coLbalFzwh4javyyCwFphWenXP9NP0yqcK13WLBFd2MiC4hkweI9rW/
	 k/bPZW2TEMDV+vCPJQXG6Neh3S13heGhCihNymUWHB34aoe6yzp0TEfaPhWlWkkQHqWn4
	 /fw+SA6EvRganKPJRmV8y3VggVY+ui9EPvReO2TdpviglP78AiqxPfi2pPDOCcbCJ2qEB
	 jsFeg4HshdFQTEsnI4oENVNTcbA/Ho+HK4ohgImphlcbbBxUmiF0HM9KxEIJLDg2Fvsi6
	 93mJsSyW7nYQ6YbzWUuAtaUVtZnK4FhACGhwSAoNKAndUWCjUcUgAWhfU2LhBFhpWVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPv+nxMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDA2606A691;
	Sat,  5 Dec 2026 10:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPv+nxMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1EC51F0092B;
	Sat,  5 Dec 2026 10:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467305;
	bh=wSlF1pQhvvDtd0T6g3CfjcjHTw2IPLTLNlgNtp4rPlo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPv+nxMT5anc35xPn2Z3wPHbgxPOXCL+XUM+p8TTMCcR2FzViKz/VmXdpgVvwBb/o
	 rdJ+I55Rk+5iIZwvIX+zTPGDErUOA9YJsVWS96CF2+H/ta2lKrM3wr0myCAL8uNkRT
	 ZV5q3NXI8mwpyy2MKo+dW1P2qZWRzAXd1+WhJZdQpYDR5ORrXPCq3ZCEUYs09kdeUn
	 DvyUxncTmzffp0OV83q/QCnpjXk4M7bQmi+2sLL7f3SMxbGtf7MLUoSP5Oof3KqUcn
	 6/oIFDxxBSar4j1Ww4sEk7jvG9jyL6PHNH3m2TlZLK7tC6Xxnd1RUVvD58YVxCnYye
	 cNCtn7RKvjTzQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnD6-00000007UWT-0Bh3;
	Sat, 05 Dec 2026 10:41:44 +0000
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
Subject: [PATCH 6.6.y 3/5] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Sat,  5 Dec 2026 10:41:36 +0000
Message-ID: <20261205104138.1432063-4-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104138.1432063-1-maz@kernel.org>
References: <20261205104138.1432063-1-maz@kernel.org>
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
index 0794bb3e89a94..8a786d95547b3 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1934,7 +1934,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.47.3

