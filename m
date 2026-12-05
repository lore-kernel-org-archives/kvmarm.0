Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467312;
	b=D6N7QshGA2BFcD7NyOJsTGX866mHGImP958QQWSnxh/gno/nDt5gmjl68OWIWLDn4roF
	 0hJOCX9Ftgmp2Ycf+1ZlRRKGqngcaM6GX7L7eCvMS9MNNBrfYdTmxPocIRb9ExHZ9mAbf
	 Vg2EgTN8mBR0xVEQZWOH85dIdUwLixxW/koVyuAgorDUL8NMgXCwpBP6rSyhN+eFLY3EU
	 +IkfY8Y42seYTA5BxOE5wedFouu3k2S+2fZBZLADj+tRZhjjkob6f1I+GcV5QUDWx9bHA
	 IWkWk0i2xC0bj3nSTQaItr6nvf4iNL3oIMtMTLoN7QGsCcZX+KJmp70kVjvkw5U/wng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467312;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=NXGsPXMmb9r8eTTVkxhqNVLG1RcPXZGOADO6qUlaU4U=;
	b=hHgPKfKwQKk3B4Ty+eZ3nFczqrq2Z9NGqUmE8v95oOepNkvL8Jz6sokzwIlmeBssse3Y
	 tcOGvspNfyrmrymnY/FHBrTtkfSitGr6mRDmvC/r/meEwbJEstdVaeRWvTKNXXQ/61LGz
	 2Yv7LmGWFdMwU0JisRFioW7aBApRCPr0XN4EvsP/AVXtyADTAoE/qgk2XZfB1ga9nqVCY
	 2iyLwoYpzAQERF65qPw2L9qjRvw0/vHJogBWKudoPmmHLD7U4OjYKNInpWRMIGnvc6E+o
	 Q6sqtuW/K/PyPWRc7TJRlmazLfAqMG1LC8kdcYtPkLtXYkfZuNdf6ce9dThAfITB3Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUyeenSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115E4606A6A1;
	Sat,  5 Dec 2026 10:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUyeenSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881161F00A1C;
	Sat,  5 Dec 2026 10:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467311;
	bh=NXGsPXMmb9r8eTTVkxhqNVLG1RcPXZGOADO6qUlaU4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUyeenSn23WmdteqtpgFOW7iUAMudpDL4B1c8uDrKaktHp13Otr5q8W0/vCghuAwV
	 hspNqoIDjcXi6vv2RhEozR5YgZhO/V4zaAZ3i8NSkvBHcN7iAnvCWDOmc2bLHmTu88
	 gnzvigYAmCGNa+YBUmOXXejI99GRA/e+NHgSm5GkUQvxt2kgYMhvakhN9bt+FXaz5T
	 PsI5edKzgmougu3EE3pJD4cDYBTkpkUGvN9iqK5vRy0sdx+31I9s8TST6WM1QMMHmu
	 TbOUSfV69o6yn3N/9///97hE8GVXiNQVXvnz/QZaVx1Qb9hnq2QFIlE1NbwTt78VRq
	 AN9MLSyyM+rAA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnDB-00000007UZr-3NfA;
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
	Raghavendra Rao Ananta <rananta@google.com>,
	Stefan Teodorescu <fane@google.com>,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 6.1.y 4/5] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Sat,  5 Dec 2026 10:41:43 +0000
Message-ID: <20261205104145.1432112-5-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, rananta@google.com, fane@google.com, melotti@google.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

From: Raghavendra Rao Ananta <rananta@google.com>

commit 0403edd7fc1c8d1263e179e85d0e987dcc838193 upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), scan_its_table()
walks guest RAM to restore Device Table Entries (DTEs) and Interrupt
Translation Tables (ITTs) while holding kvm->lock, all vCPU mutexes,
kvm->arch.config_lock, and its->its_lock.

Because a guest can plant valid DTEs with num_eventid_bits = 16 (size = 15,
or 65,536 EventIDs per device) pointing to zeroed/sparse ITT memory
(!lpi_id), vgic_its_restore_ite() returns +1 for each unmapped entry. This
forces scan_its_table() to scan up to 65,536 entries per device (up to
4.30B reads for a 1-level flat table or 21.48B reads for a 2-level indirect
table).

Because scan_its_table() lacks signal checks, executing
KVM_DEV_ARM_ITS_RESTORE_TABLES monopolizes the host CPU in kernel
space for tens to hundreds of seconds.

Fix this by checking signal_pending(current) at the start of the
scan_its_table() loop to allow immediate cancellation (-EINTR) if a VMM
timeout or termination signal arrives.

Fixes: 920a7a8fa92a ("KVM: arm64: vgic-its: Add infrastructure for table lookup")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
[maz: added cond_resched() for non PREEMPT_LAZY capable versions]
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 3cefeb39debf5..cffcdb0e71972 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2225,6 +2225,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
@@ -2240,6 +2243,8 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		id += next_offset;
 		gpa += byte_offset;
 		len -= byte_offset;
+
+		cond_resched();
 	}
 	return 1;
 }
-- 
2.47.3

