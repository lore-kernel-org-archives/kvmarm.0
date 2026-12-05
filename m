Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467298;
	b=WJVsts9PhbtguEkfwBwi2uOZWXaxqoXiqJDVjciyfdT08zKsqhsf3DWHCgCQ6jdbgeu1
	 t7Vz7550EXhSpYgIvMf0PCM76q4JO7WtRt6jOqbmCfVg8y66ueTCl7nDqm9UNhfr8YSrN
	 qgDWlSlKbE1qWlqqGW3XIz890lqYqapJaU6rkyjpK0bMQfk4ToUk9x5YLdP6M2sSyCub/
	 z1GbhC9RMET7e8CFr2kpaZeWeWsIkTtjpVLKTRyrvCZ8TSyKDyYcMv5nRSBlxjVsXLwKG
	 Z0xhgdrizjfaLh1EKpyexky9BuFlR4ZigZO7vE9CzPgMbBe505SGAxVDsZ6g6NFHcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467298;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=kSG0S6Z4B+fyvj0xTEo4AZDposuOxtNR8o4t+FeD0MI=;
	b=FkomBaEl7obw9uawNDmYkd3Srwqe2dJmqfhJGtfk9/6R0c4YXsVJaeU8ChncZayXsvLg
	 vo2hUBE2der1DzdjIkjasI0c0idbvufjDreFhEGqXdiTXcGXKxTt0yDlF/Pn8LwDCn6th
	 rLea7XjbpJpWX8HCUfPAUZaHRCYKuj4bP96t36hpllJ+kWpPlV/R/i9RneLgpI4NFcOtP
	 GPb9VeRpJuQwvUyzxDqLtypr4oPI/hh86Qf0BPUeLt8d0Lo/ALQpuqfNrM0hEr5n6jETI
	 ZHQgejUt2cU6Tr+q1OZWsiNgXlrstfT4CLc/Js+WeLKgjwdr6TN5TMLPNISt4GHHXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nluKy33t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B331606A33F;
	Sat,  5 Dec 2026 10:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nluKy33t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271831F00A1C;
	Sat,  5 Dec 2026 10:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467298;
	bh=kSG0S6Z4B+fyvj0xTEo4AZDposuOxtNR8o4t+FeD0MI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nluKy33tgXfyz6wV781OFjM/ShwmHGYrURelCySI4+/A8H2j+jKMGj3aauR8i9dhh
	 ypcmVaQOU4S0qFmhV+tZC5AMQ5wyPrYl3zSpn/fnA3uPVziLI3MNrgLtKaIgZp7tPK
	 T6XBAEVjPBOXW4uFExzkGlpwlgveOQTEeMzHqAXtKStT6ZquvaUpYNB8emRZyvE73d
	 zMSPIseK9o53+BPxGOpzJBmhUlvqqpnPG1UY3Je1BF+KbAr8SiqkP7bNZOYq57ha9C
	 fPHlWIv0Ojt4McHlKWDaqB/ly91lssjmi9Lp3036NlEiLcJ2ZaIi5WnY/QLgKPzZwy
	 vzqPoY/O1IXEA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCy-00000007UT8-1wsR;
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
	Raghavendra Rao Ananta <rananta@google.com>,
	Stefan Teodorescu <fane@google.com>,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 6.12.y 2/5] KVM: arm64: vgic-its: Bound PINTID during ITE table restore
Date: Sat,  5 Dec 2026 10:41:28 +0000
Message-ID: <20261205104132.1432014-3-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, rananta@google.com, fane@google.com, melotti@google.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

From: Raghavendra Rao Ananta <rananta@google.com>

commit 1e9b13ae786d3846a3722e88907e4f3b371c343f upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), vgic_its_restore_ite()
validates only that the restored interrupt ID satisfies `lpi_id >= VGIC_MIN_LPI`
(8192) and fails to validate the upper bound against max_lpis_propbaser(propbaser).

Since the ITE PINTID field is 32-bit (bits 47:16), a guest can plant an
out-of-range LPI INTID in its own in-memory ITS tables prior to restore.
When direct MSI forwarding attaches (via kvm_vgic_v4_set_forwarding()), this
unchecked intid causes two severe consequences:

1. Out-of-Bounds Memory Write:
   In its_vlpi_map(), lpi_write_config() calculates the configuration byte
   target address as `page_address(map->vm->vprop_page) + hwirq - 8192`.
   Since vprop_page is a 64KB page-granular host allocation and hwirq is
   unbounded, this causes a 1-byte read-modify-write up to 4GB past the
   allocation into neighboring memory, with both the offset and written value
   controlled by the guest.

2. Hardware Command Queue Wedge (Host MSI/IRQ DoS):
   Immediately following the write, its_vlpi_map() issues a physical VMAPTI
   command with `virt_id = map->vintid`. Because virt_id exceeds the hardware's
   architected ID limits, the physical GICv4.1 ITS command queue halts on the
   malformed descriptor. The hardware read pointer becomes stuck, causing all
   subsequent ITS commands to time out and permanently breaking host-wide MSI
   handling until reboot:

     ITS cmd its_build_discard_cmd failed
     ITS queue timeout (24768 24481)
     ITS cmd its_build_mapd_cmd failed
     ITS queue timeout (24800 24481)
     ITS cmd its_build_vmapp_cmd failed

Fix this by validating the upper bound of lpi_id against max_lpis_propbaser()
in vgic_its_restore_ite(), mirroring the check in vgic_its_cmd_handle_mapi().

Fixes: eff484e0298d ("KVM: arm64: vgic-its: ITT save and restore")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index b4bf9dc811e2f..3a4487d3da32f 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2232,7 +2232,8 @@ static int vgic_its_restore_ite(struct vgic_its *its, u32 event_id,
 	if (!lpi_id)
 		return 1; /* invalid entry, no choice but to scan next entry */
 
-	if (lpi_id < VGIC_MIN_LPI)
+	if (lpi_id < VGIC_MIN_LPI ||
+	    lpi_id >= max_lpis_propbaser(kvm->arch.vgic.propbaser))
 		return -EINVAL;
 
 	offset = val >> KVM_ITS_ITE_NEXT_SHIFT;
-- 
2.47.3

