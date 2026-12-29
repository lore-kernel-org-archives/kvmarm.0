Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=138.2.182.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510745;
	b=sU3LchMFwmMb9Gnwm4YR5NsL4fbsDJy4dpG+HO6cPwe8e8rxF75Z7FPftF6X7pn9I+8t
	 F+jVPV+qK8itQXLF+YqngNy11Zu9V+T6dIu3jOpc62SImUuxO54YJ+z70DMvhLCEt2KUU
	 5T9S7cm3wmBIRLGR2j7zb6NOkDL3tNH9re8VSSi7jfZxwB6RZleSk7CAcrot9Q3t+6IcN
	 V3BJxHLm8QO9i1vgQ7TxDEWDk48QcCdDDFQj74l9q+G9hd77QWIQdt+nvq25dA8PlZv/w
	 q5O0ADeK51yNlBTr8Jtkc7q83L1Mf1FA03mZ2HNS/NccLVuWA08Loqt3ZoFdhEYnQ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510745;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vDdgX3VGMkXP6mOPmV+OYXRnsyNA0fdyDIMSf+6hUiI=;
	b=ciNWNv7nhbnZ/RxHyNuHMi7ofadLUh7oAj7FvOqyiG6mL/FrK+R6HLegqed5Zay3O8+X
	 VoxvMLnfbvjoLK+ZEi1z6naqxAT90ftPqhLB+IOVn0YzooezimYleueITG62DeELXQDjO
	 drhyaZWYJEJqIpa6VAXDUG7l4HQwDW4A3iPGeXKJdkkJpzDe6Ll883TJlxO3JmB4Yw6Xf
	 T9CJEkSp/9HI2ViLItzxphFalzgmUGPl6lQqIg6CACqC/Hk85UhfqYBtmEaWyaKVaFLvM
	 8QUdy8bXkaaU+V63MQ/j5yESSfrSgAqwTb8FDsLlM7xaFEaUC5EBcv3QPv+6gtAEW6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=138.2.182.238
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [138.2.182.238])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1F32606A31F;
	Tue, 29 Dec 2026 02:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F32606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowECWnhJ9GDNrKlM0AA--.62844S2;
	Tue, 29 Dec 2026 10:18:50 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: kvmarm@lists.linux.dev,
	maz@kernel.org,
	oupton@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	Sascha.Bischoff@arm.com,
	jic23@kernel.org,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lkp@intel.com,
	julia.lawall@inria.fr
Subject: [PATCH 2/2] KVM: arm64: gic-v5: Annotate the IRS lock requirement for VPE setup
Date: Tue, 29 Dec 2026 10:18:35 +0800
Message-Id: <20261229021835.1852982-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
References: <20261228210719.1808973-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowECWnhJ9GDNrKlM0AA--.62844S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1xuFy7Gr47AF45uFW7Arb_yoW8GFyrpF
	s8uas7ZryfWF47Xa4Dt3Z3ZF1Y9398Jry5W3yrJ34xAr1UZFWkZa4Sy3WSqr4qgr9agrW8
	Zw13t3WYvr13K37anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Eb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjc
	xK6I8E87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxa
	n2IY04v7MxkF7I0En4kS14v26rWY6Fy7MxkIecxEwVAFwVW8JwCF04k20xvY0x0EwIxGrw
	CFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE
	14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2
	IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7IUnfnY5UUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAUsR

vgic_v5_irs_set_up_vpe() asserts that vgic_v5_irs_lock is held, but
the lock requirement is invisible to callers during context analysis.
Its only caller, vgic_v5_db_set_vcpu_affinity(), already holds the
lock across the VPE_MAKE_VALID case.

Add __must_hold() so that the compiler can check future callers too.
Keep the lockdep assertion for runtime checking.

Developed with assistance from OpenAI Codex.

Fixes: d749533c006d ("KVM: arm64: gic-v5: Implement VPE IRS MMIO Ops")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261227220657.2XuULUJ3-lkp@intel.com/
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Link: https://lore.kernel.org/r/0da64c5e-22aa-df6e-67d6-55bd27099a5c@inria.fr/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99a..6e3dbc24bf2 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -339,6 +339,7 @@ static int vgic_v5_irs_set_vist_invalid(u16 vm_id, bool spi_ist)
 
 static int vgic_v5_irs_set_up_vpe(u16 vm_id, u16 vpe_id,
 				  irq_hw_number_t db_hwirq)
+	__must_hold(&vgic_v5_irs_lock)
 {
 	u64 vmap_vper, dbr, selr;
 	u32 statusr, cr0;
-- 
2.34.1

