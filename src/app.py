"""
基础Web应用 - 用于演示Docker基础功能
"""
from flask import Flask, jsonify, request
import os
import socket

app = Flask(__name__)

@app.route('/')
def home():
    """主页 - 显示应用信息"""
    hostname = socket.gethostname()
    return jsonify({
        'message': 'Welcome to Basic Docker App',
        'hostname': hostname,
        'environment': os.getenv('APP_ENV', 'development'),
        'version': os.getenv('APP_VERSION', '1.0.0'),
        'config_value': os.getenv('CONFIG_VALUE', 'default')
    })

@app.route('/health')
def health():
    """健康检查端点"""
    return jsonify({'status': 'healthy'}), 200

@app.route('/config')
def config():
    """显示环境配置"""
    configs = {k: v for k, v in os.environ.items() if k.startswith('APP_') or k.startswith('CONFIG_')}
    return jsonify(configs)

if __name__ == '__main__':
    port = int(os.getenv('PORT', 5000))
    app.run(host='0.0.0.0', port=port, debug=os.getenv('DEBUG', 'False').lower() == 'true')