Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467311;
	b=ldGPl/c3ovOC+cTkWPiSS2XlyHu9sF3iOM4wNp6MN7W1STac4NXmTsMri18fMKvRCZTB
	 fGj6KIdwrR7B6Y0YtrONX8ykQkzCIZjCoRP2XPyQjGvgoN7pwdL9MOZI+5Us24Uhum9Nz
	 iyyIpx/HJ0g9k2zuIDHCJC00Cg9/89h93FDHlGI6Zap9LjSAQbJ/qbMGDUqs6Daa5QSt1
	 dDYB+DPeomZOMo/Muza8J/mcQ9lE5EVQzweLf4aTJRb1HYR6TsQGFIYhaNFRE9I74rUmi
	 ny//Wd10BSD2LbxGy8XrqDh9NP586E5a2WW5zQ31Bt9TfVawVZFP8uitkL02EGmS4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467311;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=Ybvnbuhy3jXJiK8cnehz4ficdNhAX1tk1K3W2lNiVLw=;
	b=3nzGjx0/PwneVokUdDqpeiqIe/zl58m0Ii9IiB+TMDAEKAjYvfWy8vvnlJvd+Aj8VoAN
	 b5fktacuaPzLb/FUagTmGfzxmYcWg7ZEIU2hOAXuf6c70oyvzVTr373JmvhC4jQax5V5A
	 qmSExrZobmFaacziEUd6+G5H1W0SuQyK2FFNPs1LrZdCcEReL8zrS5gqQbDJnXiDPPxV0
	 6yeHyGbSvXrgUMQh23eHw7g9UvysASrZaDKdJdSUI/fFvIYYuLWa2z+ObiJwyXcQxqmPo
	 ++FkV7WYY+Na9PuM4lOXDEcXDfVrgSXwEK8XxMECSDc/wgfjAyuACvd1iKqdZIGao/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGR1uUlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC1C606A33A;
	Sat,  5 Dec 2026 10:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGR1uUlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32BDD1F00A1E;
	Sat,  5 Dec 2026 10:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467311;
	bh=Ybvnbuhy3jXJiK8cnehz4ficdNhAX1tk1K3W2lNiVLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GGR1uUlObcUvOf10bkMRda1AAU7vk8RFOD4YVlW98mMvIjoeHWCQiLEKRfvIiR+fA
	 WwhhRwPbrOgruACH5tD6zEPEBklwLaedrcNmQ2NhkWNLHhn4rg+HXko6q+WyRg2zK5
	 xkVoKBJiZQGsaD8ctk2SKxIU6rCB/ydFxg6tzRLZhqFZsvGt7DoeVXV32un2keJzHh
	 cKb/MvTR4HWVjVEYAT91Q72ozpLplybx1Ci5rEpON9Q1gdSFDwRwfFSD1yetL1DZkW
	 67aDZyFPHqv39MDYQO0J9nWthHIm0pCxqDh1dFcYKGN0VMA2g7CUXuy+5dJ1K2uXmE
	 CktA9OMvwrIcA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnDB-00000007UZr-2LuA;
	Sat, 05 Dec 2026 10:41:49 +0000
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
Subject: [PATCH 6.1.y 3/5] irqchip/gic-v4: Contain VMAPTI vINTID to the expected boundaries
Date: Sat,  5 Dec 2026 10:41:42 +0000
Message-ID: <20261205104145.1432112-4-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104145.1432112-1-maz@kernel.org>
References: <20261205104145.1432112-1-maz@kernel.org>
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
index 69ba89a92a16e..2d886842b1cdc 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1931,7 +1931,8 @@ static int its_vlpi_map(struct irq_data *d, struct its_cmd_info *info)
 	struct its_device *its_dev = irq_data_get_irq_chip_data(d);
 	u32 event = its_get_event_id(d);
 
-	if (!info->map)
+	if (!info->map || info->map->vintid < 8192 ||
+	    info->map->vintid >= BIT_ULL(LPI_NRBITS))
 		return -EINVAL;
 
 	if (!its_dev->event_map.vm) {
-- 
2.47.3

