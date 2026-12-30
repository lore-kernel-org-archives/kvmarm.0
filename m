Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602311;
	b=F7822QNIbGaVU2t0wuYjZo7vOfLbeg8S5Fn1udHhROwt4hC/OT6bPZrObKqKye6yP/bb
	 TOJqtltz+XidM0PGj9lrstZAwbPtfiPQfCmJ/OPiVDZuAPq6XW0MHkObfmiSHUM5UmIi6
	 xxTGd21QZ6PkAguc4nZX1cQCWhBw++wUBaIKIsdxsraQ70xbCkFIsItXIcJcNAi+1x9C8
	 8unxnmnjFmim/r5zYPgX3r0xzoumhUe0HO9AbjceMpBBj+cbGVxcqMJ2+7QorYHytywg2
	 V6dMK5N5tJ5yO4fXKDHdgDc6DA1KXDY674AE2o+fpzZrFtr+Nf9fhCwWA0XuF2miUuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
	b=5s7sY6fPqWCER5IyJ1uHSFCnvhWbeGoqb3j9W0e45xHUlexPHo8vdfkbJZIyHouQrcBj
	 RT9WHGXS/W17OIJxKl01t46bLVs3wFb5gtd1AOKxpT6PDnIEGdBBDOY1Q0Lk1KJ4SiMD6
	 zKZt2zY6u7Q3aIxb5qHOMf0UaRGBKcpUT0UeQN8F1Rc31U1NVPZvaTggggoNhDxTqar+z
	 aBoGH1JFpNWk4s50iCGdlzZreW2MztaG5GG6QXrvP3MFEwroD/sL9C6ETRrc86Zm/wmhT
	 eXYVkn5M5PT3SRozPSm3LAsUj3qcDAYmHqhEQMK4FDSUpr5WslOYNhXhbig0kLk7sOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chalk.ai;
	spf=pass smtp.mailfrom=chalk.ai;
	dkim=pass header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=KDfEg+5y;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56695606A31F
	for <kvmarm@lists.linux.dev>; Wed, 30 Dec 2026 03:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56695606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chalk.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chalk.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chalk.ai header.i=@chalk.ai header.a=rsa-sha256 header.s=google header.b=KDfEg+5y
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c3441515fso876002185a.0
        for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 19:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chalk.ai; s=google; t=1798602310; x=1799207110; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=KDfEg+5y7IRCLBkJM1G7iVCvIQUA2bxWyh0DqjrW2iK2cmttJiSjKhVG8JJALPVOQG
         mJppN6NgpB+7NnDg4hWa6Hc4Gi/M+R4gi4lAT/5SvRpdtx9n0zexaOcAWZdHgTtbZ2Xk
         NUZr0WOdcjn2Wojp7r5lJiGmqx3ktr90j5r2T+KGGqpoROse+HG9CLMrGyezhwFHPiMt
         MT01uvdAPYIzJ3ALtU5mPLBAiFHBjw8tgOGit4hNykMwmLiJ/TIhJW6Ev5+ok41UpaNV
         IwIykN3l16ev72hqGkFH2+kIXFPuFQEJriMj5cUC2wjD7R77utaMgp6SmDDHfDTuUcqa
         HSlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602310; x=1799207110;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEEAXl/XX+lz3I24jrO1daTUj6/JpQ4U/gRbh85xJcE=;
        b=reN7PKxLJaS9YAzWbN6FeWZ5hDKBYqmuI4tOJAyL5l0eYtPRjMAMxwePd7Oe4Ql5Is
         AGxRV201LhGjiigzghWxv+6D6OAjWN+aihsmKZx25TCBC3ub0yX15Cz5TrJJ2Od6+v1U
         QdzoqC69VfhlYTt5S7qCDW8/L5gJ0rGMK/iqhOLP4LP30SbC/ofyyJL9IxzwSPPy52XE
         epWMSAZWo8l2ne5rTSFE86G3QgtGmXp+WF99KGmsqah64UxyOD/rB/a5rGogADhBV7qX
         9Yzx3Z1Ft5y3xBb3FDUF6czVwHNjq8Y/PKpRbItRIKP+o5u02DdvzA63NJABOQ7vKpnX
         xnUw==
X-Forwarded-Encrypted: i=1; AL+hErEEz96xX79yXUWRo7GKYZNQoKsM5y3yDfOZo+P30YgxVE1s9DO/bdfD6Jft/efHa1lcwGtrEOI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHi9qQHm06GvLhlLqKg86YEtQd3Nbgv7NJ3GNl7+DTpHMbwAg2R
	O0hSUjh0pZCriZJY/g0iMg94gBBsIHgiQw7i09wDBbwkW0G30p+NHY5wRAS+VWeFbPc=
X-Gm-Gg: AZFdTZdzi17/OncOTHR7nY1ptZT1cZmJTJVQZCut1BsfudRJOzj1MwengmjmrAbYAnA
	U1wLWIXHq1r2jK6MdD1jX+b9rG02HL60gqo6l6bmEepKOY8AC1c+HHVz/dbGbUQcNptgAjqzUcA
	UGk/1eYWdJtFEvPRDbBnNq5e8CQwVLXHw0GP6hn3SbHjKUTAdvDbRHLwPpQ7y3Q/He5lDjz+MC4
	zkSaGjAeTexoSgyedNvWFxVx/5dYvRpybOeAJ/c8ComoJItXZvE4wsO/ovcxtg8lSOk9zPlldjh
	gOCnmets7aetzRGUKelHIay9Mwb3mLQ8InVezca6aba9oGIFaJafx8YQOOUXv9W3pfl9OnWwCBr
	fEdntUg2pjX4yMk7MnqytH5Jfj5P/qAYm83dgp/SoQWxfKY7B5XIDinNAVx5R7RAxeUif24itLl
	C0+gViAndjn5hcETSjEKU99Erh20XQtznhkdcVm1iX0rg3TfJZWOmGfuLbx5EVaMk1/q/13KVNa
	gUHewz5wPplMGEoFf0XXV0YYl0jahNS/Vj6RpM+3LoiNQd9SAMFfepqUZ6rgG1v/aVP+NR1FfZk
	GsmtfPRxR2VsgQPPrNEjY330Z5NcpPOwhbYylCO00FfV3LEUB1FMu76mR2RRIDVOUKc00YrMcNU
	7x7vIz1Cj/gAPLpTEZLR9RexBCsI4oqPOdaa+vTdZ4KK6/hJiPitzxGBGdg5R+LIgsiBn
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr4429252185a.9.1798602310229;
        Tue, 29 Dec 2026 19:45:10 -0800 (PST)
Received: from dmitrys-MacBook-Pro-14-inch-M5-Max.tail0de09.ts.net ([2600:4041:423c:2700:ec8a:62cf:618f:c351])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm2473802385a.35.2026.12.29.19.45.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 19:45:09 -0800 (PST)
From: Dmitry Spikhalsky <dmitry@chalk.ai>
To: Sean Christopherson <seanjc@google.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vishal Annapurve <vannapurve@google.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Nikolay Borisov <nik.borisov@suse.com>,
	Yan Y Zhao <yan.y.zhao@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	Chao Gao <chao.gao@intel.com>
Subject: Re: [PATCH 5/5] KVM: TDX: Add sub-ioctl KVM_TDX_TERMINATE_VM
Date: Tue, 29 Dec 2026 22:44:11 -0500
Message-ID: <20261230034411.54529-1-dmitry@chalk.ai>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <aIzu4q_7yBmCIOWK@google.com>
References: <20250729193341.621487-1-seanjc@google.com> <20250729193341.621487-6-seanjc@google.com> <b27f807e-b04f-487d-be13-74a8b0a61b42@intel.com> <aIzu4q_7yBmCIOWK@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Aug 01, 2025, Sean Christopherson wrote:
> So I'm leaning toward keeping "KVM: Reject ioctls only if the VM is bugged, not
> simply marked dead" (with a different shortlog+changelog), but keeping vm_dead
> (and not introducing kvm_tdx.vm_terminated).
>
> Thoughts?

Is this still the plan? Adrian and Chao were both fine with it, and
patch 1 has since landed as commit 8cd280282d12 ("KVM: Never clear
KVM_REQ_VM_DEAD from a vCPU's requests"), but I couldn't find a newer
version of the KVM_TDX_TERMINATE_VM patch.

We're evaluating TDX for GPU-backed confidential VMs, and slow teardown
is a real problem for us. Two shutdowns with QEMU 10.2.1 on a 7.0-based
distro kernel:

  VM memory (cgroup peak)    time to stop
  613 GiB                    22m06s
  687 GiB                    24m20s

The replacement VM needs the same GPUs, so it has to wait until the old
QEMU process has exited. The use case is simple: the old VM is destroyed
and the new one gets fresh guest_memfds. The VMM only needs to be able
to finish its cleanup after terminating the VM.

If you have a branch, or plan to respin this, I can test it on the same
host and report teardown times with and without the ioctl.

Thanks,
Dmitry
