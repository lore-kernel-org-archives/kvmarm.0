Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565266;
	b=H1j6cDgNSDMMl/1bmsXganSAL/x79A5tmGmwlq4BM+k7lWoSpjwjs2nSLpNf6Gy8OIQU
	 cu1K8W41bRkiZ2ip/DchMHTmrZmzVHe2vvqlB7DXNitwtZKu+fBgmxjK5lhJkPJafmxN/
	 nINKwmKmPmKZJ42lUmKaHu0ukKQ6CEy1twz8fROocH23DwfHAnqiUIK2aY79Iis8mNfeR
	 2XHHYyc01rk/8hKw9LHQcI+w30eQG5XrJZcbUaipngLciBvYQ/ls+2Tcq1lS4lTby3ogl
	 +r7txpK7/m+Hr46aIMB+o79PMUuU5JBMoHDCvXhPRaM47EJiI0B7fg2tg2lgLycKZfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565266;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KhqOuOUwfwNGpEDcUwadEl9dnu2H3ptuD96r9hS6VBY=;
	b=qTAxfXlh1/LHFSwTc+GB2OMqXJV6OK2a+6ThlOiNQz2Ml/9REb/zIbq8KR8RHle5EDza
	 WhDqIS29iyJ3jEAvyIO5GNm7m1781APWvK9/hRt68X3d6yV1wGkRrrGgODQ1W9kXndZ/x
	 FhvsZjTPli/Vm6khWXYyRBkZTLywZshQnoJzs24oMPd/pH1LCLfP5LWEMGPg/qhurFpNS
	 jVkxFQfGFHh8Se7vAvZzB7h3805I6hgsh9mavMWX49qC09UFWTrfTtwNy/vlZ2TUY5cUN
	 qaynE0GP2C4wutAUBgp8Ig63OecCr9Qbt8QVNOpTgHRRSUM1qzr1S8K/7LBciVWQe4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UH271Ur2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C5CC606A31F
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C5CC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UH271Ur2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B8E51477;
	Sun,  6 Dec 2026 05:54:22 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2A9403F632;
	Sun,  6 Dec 2026 05:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565265; bh=f0jpimf7IqFIQ/HrjEZQzVeT6SmGvjTxRCEYuP4rhiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=UH271Ur2ZOW1DjIj9/3rmhiE2XSdRlRg67IruswJlELUWEc4hZpb5brRdOK1CnQE3
	 o7Jm3QjEfOE/YNtfy3M1N3FXmeJy+SkZ9rHnLDVfO2OhxEkT7bnPufYSbb0G/26jZr
	 AfMOa2fulo+1bQIuSTI9i7ntSzx/N+HhQY9QOTHE=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/10] irqchip/gic-v3-its: Propagate vSGI command queue failures
Date: Sun,  6 Dec 2026 13:53:46 +0000
Message-Id: <20261206135354.1519499-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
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

The single command helpers only log an error when the command queue is
full or a command times out. The vSGI CLEAR, PROP_UPDATE_VSGI, and
domain activate callbacks therefore return 0 even when the VSGI command
or its trailing SYNC/VSYNC failed.

Return the error from the single command helpers and propagate it
through its_configure_sgi() to these three callbacks, so
irq_domain_activate_irq() does not mark an IRQ activated after a failed
configuration and KVM callers observe failures. Command posting
behaviour and other callers are unchanged.

An error only means completion could not be confirmed; a timed-out
command may still execute later. Existing WARN_ON() and
WARN_RATELIMIT() in the KVM vSGI MMIO handlers now trigger on ITS
failures instead of only logging.

Signed-off-by: Jia He <justin.he@arm.com>
---
 drivers/irqchip/irq-gic-v3-its.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index 282e4bafb084..b302d1ea446c 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -1212,7 +1212,7 @@ static int its_wait_for_range_completion(struct its_node *its,
 
 /* Warning, macro hell follows */
 #define BUILD_SINGLE_CMD_FUNC(name, buildtype, synctype, buildfn)	\
-void name(struct its_node *its,						\
+int name(struct its_node *its,						\
 	  buildtype builder,						\
 	  struct its_cmd_desc *desc)					\
 {									\
@@ -1220,21 +1220,24 @@ void name(struct its_node *its,						\
 	synctype *sync_obj;						\
 	unsigned long flags;						\
 	u64 rd_idx;							\
+	int ret = 0;							\
 									\
 	raw_spin_lock_irqsave(&its->lock, flags);			\
 									\
 	cmd = its_allocate_entry(its);					\
 	if (!cmd) {		/* We're soooooo screewed... */		\
 		raw_spin_unlock_irqrestore(&its->lock, flags);		\
-		return;							\
+		return -EBUSY;						\
 	}								\
 	sync_obj = builder(its, cmd, desc);				\
 	its_flush_cmd(its, cmd);					\
 									\
 	if (sync_obj) {							\
 		sync_cmd = its_allocate_entry(its);			\
-		if (!sync_cmd)						\
+		if (!sync_cmd) {					\
+			ret = -EBUSY;					\
 			goto post;					\
+		}							\
 									\
 		buildfn(its, sync_cmd, sync_obj);			\
 		its_flush_cmd(its, sync_cmd);				\
@@ -1245,8 +1248,11 @@ post:									\
 	next_cmd = its_post_commands(its);				\
 	raw_spin_unlock_irqrestore(&its->lock, flags);			\
 									\
-	if (its_wait_for_range_completion(its, rd_idx, next_cmd))	\
+	if (its_wait_for_range_completion(its, rd_idx, next_cmd)) {	\
 		pr_err_ratelimited("ITS cmd %ps failed\n", builder);	\
+		ret = -ETIMEDOUT;					\
+	}								\
+	return ret;							\
 }
 
 static void its_build_sync_cmd(struct its_node *its,
@@ -4333,7 +4339,7 @@ static struct irq_chip its_vpe_4_1_irq_chip = {
 	.irq_set_vcpu_affinity	= its_vpe_4_1_set_vcpu_affinity,
 };
 
-static void its_configure_sgi(struct irq_data *d, bool clear)
+static int its_configure_sgi(struct irq_data *d, bool clear)
 {
 	struct its_vpe *vpe = irq_data_get_irq_chip_data(d);
 	struct its_cmd_desc desc;
@@ -4350,7 +4356,7 @@ static void its_configure_sgi(struct irq_data *d, bool clear)
 	 * destination VPE is mapped there. Since we map them eagerly at
 	 * activation time, we're pretty sure the first GICv4.1 ITS will do.
 	 */
-	its_send_single_vcommand(find_4_1_its(), its_build_vsgi_cmd, &desc);
+	return its_send_single_vcommand(find_4_1_its(), its_build_vsgi_cmd, &desc);
 }
 
 static void its_sgi_mask_irq(struct irq_data *d)
@@ -4398,7 +4404,7 @@ static int its_sgi_set_irqchip_state(struct irq_data *d,
 		val |= FIELD_PREP(GITS_SGIR_VINTID, d->hwirq);
 		writeq_relaxed(val, its->sgir_base + GITS_SGIR - SZ_128K);
 	} else {
-		its_configure_sgi(d, true);
+		return its_configure_sgi(d, true);
 	}
 
 	return 0;
@@ -4466,8 +4472,7 @@ static int its_sgi_set_vcpu_affinity(struct irq_data *d, void *vcpu_info)
 	case PROP_UPDATE_VSGI:
 		vpe->sgi_config[d->hwirq].priority = info->priority;
 		vpe->sgi_config[d->hwirq].group = info->group;
-		its_configure_sgi(d, false);
-		return 0;
+		return its_configure_sgi(d, false);
 
 	default:
 		return -EINVAL;
@@ -4518,8 +4523,7 @@ static int its_sgi_irq_domain_activate(struct irq_domain *domain,
 				       struct irq_data *d, bool reserve)
 {
 	/* Write out the initial SGI configuration */
-	its_configure_sgi(d, false);
-	return 0;
+	return its_configure_sgi(d, false);
 }
 
 static void its_sgi_irq_domain_deactivate(struct irq_domain *domain,
-- 
2.34.1

