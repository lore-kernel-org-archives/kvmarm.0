Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375594;
	b=4sm+todVS6J+7DUSAE9ZyE+2JKEB27k/oyilKHxiIN4rCtlxwykTGeTX6j4rdVifpWG1
	 UQ1P8MprNbtK134qTLfMcx63eyh1NMcmY7Xw74sBjgT2nOHcFcpma46tmhRNbQgq3XRCa
	 S4Mxi4s+JyhQOWgLImWdy+6kzYnFitSP5ePklZmFf9L3v9wC149+d5xhuJgnSIQJQVCvB
	 T9edXcPyxMx09GnX02D6q5QtPr0PZ7FikTyFwo4uCtEVoDkKzhgkpKrqLr09MfiXaGV98
	 zF0NdOITidqymB7sUnLQ/njHf6p62Djd9DQYeRecKMEboKBgEb9gs+uEjMYlLII0fVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375594;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DR/DxtbqCus0gYKIO5We5fmRmav7zE9BxfOQMqCC7Wo=;
	b=E7tKdTTnp/1RAMqy9gBWq3G50nniFoS/QAxDDk/2iHYf6l2nJOwT9q5MGc7Lr7+lJU9n
	 xZN9RXsKY0ai31vEQ2lHKhrptRoUC63zp9d7h0tYZnxkmLqcagyT0KRUztClh8AUMY74B
	 Cf8w7/zhVWTKgRX0m6eGTzp83xCOBsGLClASqWIzdIb6Gg9zb07WNMAywwqS17UydeJr1
	 pcm80ty3QxCadv4ahDDISNa3yHeb13IeQs1TdMlKlnj1HuTgw7hiPcpax0uy2TK0Wzht+
	 yDdk/4r/1mYEs+1pLMIwlJS6h6wIeWNJhQ0ko1d0bcXCBNyoGpvO5ELXhipLY5NrJiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Q0XsRTtX;
	arc=none smtp.remote-ip=162.62.58.216
Received: from out162-62-58-216.mail.qq.com (out162-62-58-216.mail.qq.com [162.62.58.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53878606A322
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 09:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53878606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Q0XsRTtX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796375582; bh=DR/DxtbqCus0gYKIO5We5fmRmav7zE9BxfOQMqCC7Wo=;
	h=From:To:Cc:Subject:Date;
	b=Q0XsRTtX0UNTdv27KaHbcvU7usOH5rfPyFEbNvBnG4ICVdjy+6pEEeihu1kvBp0R/
	 23nOFxsRttlebcSTXOalRUvF00xwJNxCOzCI2TcL5hh7B7MMw8PiHwAgvZJgR7U31a
	 cn2Lch8ExEAL/jGfTS7cld3HA+LXhQYe2pGwoZIc=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 3302723C; Fri, 04 Dec 2026 17:12:48 +0800
X-QQ-mid: xmsmtpt1796375568t8vwrgowh
Message-ID: <tencent_7F4786FE41389F6D2DF278CF72951B9CD209@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznPy46ZabQig9DP+BDlUu50JMQxw3f4u7tP+SmjJvnxrlBKsKtz/
	 WsW9pVoHBP1qvUGQKuHolRwJKLrUSCwfGygfW/NmomCAh8OuD2Q0vBF9197TZflhgR/lIMg5p3fZ
	 TXnbaQsJmbVKHElgfed1dSJDt+15digFOEJpQLYoRIK7bIi6Te/Bs14Kz+1PvOt+tjluH+2D9L7/
	 IkDXrp/liub8uOktNpAGAZKoF1S1IK8wGpccUVpL6N1YVkIJhlpIjdZNhxdQ6aKVRhPnFuOs2C+o
	 wNWQyFumoLCjXHu4E3lcDEsWIydGATzdQ6imNXvvgbaDDEwmaEM2Pz0qulPfeclnemalc1aQysk7
	 Kfy+8KN9AIuuU79EB5KM83Q+Ew9caZ+e8tEtjee1eYJxXYcOwQFSu/7ps3epqTyaYEQ1AWH3UikP
	 QTwDdBuii48H+tGZvsEXL2Cxr1scRw6gdRwDCOH3/mcQFbfSWfOIOexVtMzn6YqrffCMpxyfHrN8
	 kn9U6uW3qCr0Y1UAIfSTitK/pcwA3YCvHJ8OMCLbh7hJja++N1QY17TMZKOYtkE8Oa7tuixLVJn/
	 SZU72/iB4YnBoXi4xUDnMhS8rDxDWFNxxObXBABknw533qC6R0tPQqGsQJPkcM9m92dfXvzigjHt
	 i1rdgwfV6YiLwnzL5Ct8DwQ0EQFhePU8FkFwzZbDyeGUa0HydZyjJZEZRPTYKBor7/M64TVrtemy
	 AWba46qJJO6aGXBLkzuFWS6b6KKojzvjDPBYCg7mh5HSKmRIU6/gdz+Zt/iskNSrxQ0Lfgq2mSXO
	 2azWWusWglqrLViQLrEtCFgFb+4KwFqt2walPyjcZ3vBrE08CBvA6oEXfZAk9UG4fqLDZO1ZBS7C
	 secj4Nhcz5276IdL+aEEpFmAgUH0ZkcPwggXWAwuLDjq3bbyHfqNsvBK9yCVpD68zcBeU+gplpXB
	 DBWG13J/r1lxeYeICHBko38OdaVrXpYoauxHUMw+L/3vjT0UQFHkBDa6xUK/l9ubga3cqTC2ZPoM
	 v+U1GMmwKNyD9DNoz2InZnbdg6JtGnnyBxpsnmHrxeruoxmQ3R5Py516dH0sNJHkSF6LAJoQ==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Cornelia Huck <cohuck@redhat.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	Dongjiu Geng <gengdongjiu@huawei.com>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>
Subject: [PATCH 0/2] KVM: arm64: Fix RAS trapping and MTE_frac validation
Date: Fri,  4 Dec 2026 17:12:23 +0800
X-OQ-MSGID: <20261204091225.775137-1-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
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

From: Minhang Zhang <zhangminhang@kylinos.cn>

This series fixes two independent issues in arm64 KVM.

Patch 1 enables trapping of RAS error record accesses whenever the host's
sanitised ID registers report RAS, including when CONFIG_ARM64_RAS_EXTN
is disabled. Update both the host and hyp HCR initialisation paths so
that this also applies in protected mode, where hyp rebuilds HCR_EL2.
This keeps guest accesses under KVM's emulation, including when userspace
hides RAS from the guest.

Patch 2 uses KVM's sanitised MTE field to decide whether to apply the
MTE_frac compatibility rewrite. This avoids changing the zero MTE_frac
reported for VMs where MTE is hidden, including nested virtualisation,
while preserving compatibility with older KVM versions for MTE guests.

The patches are independent.

Build-checked arch/arm64/kvm/sys_regs.o and the nVHE aggregate object
arch/arm64/kvm/hyp/nvhe/kvm_nvhe.o with arm64 defconfig, CONFIG_KVM=y,
and CONFIG_ARM64_RAS_EXTN both enabled and disabled, based on v7.4-rc5
(fe6ff8d5d675). No KVM runtime testing or hardware reproduction was
performed for either issue.

Minhang Zhang (2):
  KVM: arm64: Trap RAS error records whenever the host has RAS
  KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/hyp/nvhe/pkvm.c |  8 +++++---
 arch/arm64/kvm/sys_regs.c      | 17 +++++++++++++----
 2 files changed, 18 insertions(+), 7 deletions(-)

-- 
2.25.1

